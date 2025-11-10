<#
.SYNOPSIS
    Purge le cache des URL spécifiées et supprime les certificats associés avant d'ouvrir chaque site dans le navigateur par défaut.

.DESCRIPTION
    Pour chaque URL, ce script demande à certutil de supprimer le cache WinINet/SSL, recherche les certificats
    contenant le nom d'hôte dans les principaux magasins utilisateur et machine, et les supprime s'ils sont trouvés.
    Enfin, il ouvre l'URL dans le navigateur par défaut de l'utilisateur.

    L'exécution de certaines opérations (notamment la suppression dans les magasins LocalMachine) peut nécessiter
    une session PowerShell élevée.

.EXAMPLE
    PS> .\refresh-urls.ps1

    Purge le cache et les certificats pour les URL définies dans le script puis ouvre chaque site.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string[]]$Urls = @(
        'http://cloud-vm/',
        'http://traefik.local/',
        'http://192.168.1.125/',
        'http://cloud.jconcept.fr/'
    ),

    [switch]$SkipBrowserLaunch
)

function Clear-UrlCache {
    param(
        [Parameter(Mandatory = $true)][string]$Url
    )

    Write-Host "Suppression du cache pour $Url" -ForegroundColor Cyan
    $certutil = Get-Command certutil.exe -ErrorAction SilentlyContinue
    if (-not $certutil) {
        Write-Warning "certutil.exe est introuvable. Impossible de vider le cache pour $Url."
        return
    }

    $processInfo = New-Object System.Diagnostics.ProcessStartInfo
    $processInfo.FileName = $certutil.Path
    $processInfo.Arguments = "-urlcache ""$Url"" delete"
    $processInfo.RedirectStandardOutput = $true
    $processInfo.RedirectStandardError = $true
    $processInfo.UseShellExecute = $false

    $process = [System.Diagnostics.Process]::Start($processInfo)
    $output = $process.StandardOutput.ReadToEnd()
    $errorOutput = $process.StandardError.ReadToEnd()
    $process.WaitForExit()

    if ($process.ExitCode -eq 0) {
        Write-Host "Cache supprimé pour $Url" -ForegroundColor Green
    }
    else {
        Write-Warning "Impossible de supprimer le cache pour $Url. Code de sortie: $($process.ExitCode)"
        if ($output) { Write-Verbose $output }
        if ($errorOutput) { Write-Verbose $errorOutput }
    }
}

function Remove-HostCertificates {
    param(
        [Parameter(Mandatory = $true)][string]$Host
    )

    Write-Host "Recherche de certificats pour $Host" -ForegroundColor Cyan

    $stores = @(
        'Cert:\CurrentUser\My',
        'Cert:\CurrentUser\TrustedPeople',
        'Cert:\CurrentUser\Root',
        'Cert:\LocalMachine\My',
        'Cert:\LocalMachine\TrustedPeople',
        'Cert:\LocalMachine\Root'
    )

    foreach ($store in $stores) {
        try {
            if (-not (Test-Path $store)) { continue }
            $certs = Get-ChildItem -Path $store -ErrorAction Stop | Where-Object {
                $pattern = "*${Host}*"
                $subjectMatches = $_.Subject -like $pattern
                $friendlyMatches = ($_.PSObject.Properties['FriendlyName'] -and $_.FriendlyName -like $pattern)
                $dnsMatches = $false

                if ($_.PSObject.Properties['DnsNameList'] -and $_.DnsNameList) {
                    foreach ($dnsName in $_.DnsNameList) {
                        $dnsValue = $dnsName
                        if ($dnsName -and $dnsName.PSObject -and $dnsName.PSObject.Properties['Unicode']) {
                            $dnsValue = $dnsName.Unicode
                        }

                        if ($dnsValue -like $pattern) {
                            $dnsMatches = $true
                            break
                        }
                    }
                }

                $subjectMatches -or $friendlyMatches -or $dnsMatches
            }

            foreach ($cert in $certs) {
                try {
                    Write-Host "Suppression du certificat '$($cert.Subject)' dans $store" -ForegroundColor Yellow
                    Remove-Item -Path $cert.PSPath -DeleteKey -ErrorAction Stop
                }
                catch {
                    Write-Warning "Impossible de supprimer '$($cert.Subject)' depuis $store : $($_.Exception.Message)"
                }
            }
        }
        catch {
            Write-Warning "Accès au magasin $store impossible : $($_.Exception.Message)"
        }
    }
}

foreach ($url in $Urls) {
    if (-not [Uri]::IsWellFormedUriString($url, [System.UriKind]::Absolute)) {
        Write-Warning "URL invalide ignorée : $url"
        continue
    }

    $uri = [Uri]$url

    Clear-UrlCache -Url $url
    Remove-HostCertificates -Host $uri.Host

    if (-not $SkipBrowserLaunch.IsPresent) {
        try {
            Write-Host "Ouverture de $url dans le navigateur" -ForegroundColor Green
            Start-Process $url
        }
        catch {
            Write-Warning "Impossible d'ouvrir $url : $($_.Exception.Message)"
        }
    }
}

Write-Host "Traitement terminé." -ForegroundColor Green

