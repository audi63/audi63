# 👋 Bonjour, je suis Audi63 !

## À propos de moi
Je suis développeur spécialisé dans le soutien et la communication pour les TPE. J'apporte des solutions pour accroitre leur clientèle et augmenter leur clientèle. Pour cela, je gère leur communication traditionelle et électronique de A à Z, sans intermédiaire. Création de flyers, de cartes de visites, de baches ou banderolles, d'objets ou cadeaux publicitaires, création de sites internet, site ecommerce ou de réservations, ainsi que la création de plugins WordPress sur mesure. 
Fort de mon expérience avec les plugins professionnels tels que ceux de Brainstorm Force et Crocoblock, j'évite les solutions gratuites pour privilégier la performance et la robustesse de mes projets. Mon objectif est de créer des solutions élégantes et efficaces en utilisant des techniques de programmation modernes.

### Compétences et Technologies
- **WordPress & WooCommerce** : Développement de plugins sur mesure.
- **Plugins Pro** qui m'accompagnent :
  - **Brainstorm Force** : WP Astra Pro, WP Schema Pro, Convert Pro, WP Portfolio.
  - **Crocoblock** : JetEngine, JetFormBuilder.
  - **WP Spectra Pro** : Pour des expériences utilisateur avancées.
  - **WP Page Generator Pro** : Pour automatiser la création de contenu.
  
### Langages

![Static Badge](https://img.shields.io/badge/WordPress-Plugin%20Development-blue?style=for-the-badge&logo=wordpress)
![PHP](https://img.shields.io/badge/PHP-Development-blue?style=for-the-badge&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-SQLite-blue?style=for-the-badge&logo=mysql&logoColor=white)

![SEO](https://img.shields.io/badge/SEO-Optimization-green?style=for-the-badge&logo=searchengineland)
[![HTML5](https://img.shields.io/badge/HTML5-%23E34F26.svg?style=for-the-badge&logo=html5&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-%231572B6.svg?style=for-the-badge&logo=css3&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/CSS)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-%23563D7C.svg?style=for-the-badge&logo=bootstrap&logoColor=white)](https://getbootstrap.com)
[![jQuery](https://img.shields.io/badge/jQuery-%230769AD.svg?style=for-the-badge&logo=jquery&logoColor=white)](https://jquery.com/)
![Git](https://img.shields.io/badge/Git-%23F05033.svg?style=for-the-badge&logo=git&logoColor=white)

### Style et Design
- Inspiré de Bootstrap : Je préconise généralement un design sobre et moderne, dans lequel est mis en avant votre savoir-faire, vos photos, vos services etc.

### SEO
- Optimisation pour un meilleur référencement Google. Utilisation de données structurées etc.

### Méthodologies et Bonnes Pratiques
- **Programmation Orientée Objet** : Structure et organisation du code en classes et objets pour une meilleure extensibilité et maintenance.
- **Gestion des erreurs** : Utilisation de `print_r` ou `error_log` pour déboguer et améliorer la fiabilité.
- **Réutilisabilité** : Code conçu pour être modulaire et facilement réutilisable dans différents projets.

### Projets en cours et intérêts
Je travaille actuellement sur des projets variés dans les domaines suivants :
- **Toilettage animal**
- **Développement Web**
- **Camping et hébergements insolites**
- **Restaurants**

### Comment me contacter
- **Email** : [votre.email@example.com]
- **LinkedIn** : [Votre Profil LinkedIn]
- **GitHub** : [Votre Profil GitHub]

## Contributions et Projets Open Source
Je suis ouvert aux collaborations et contributions sur des projets open source. N'hésitez pas à explorer mes dépôts et à proposer des améliorations ou à signaler des problèmes.

---

Merci de votre visite sur mon profil GitHub ! 🚀

###

## Script PowerShell pour rafraîchir des URLs

Le dépôt contient un script PowerShell utilitaire `scripts/refresh-urls.ps1`.
Il supprime le cache WinINet/SSL ainsi que les certificats associés pour les URLs
suivantes avant de les ouvrir dans votre navigateur par défaut :

- http://cloud-vm/
- http://traefik.local/
- http://192.168.1.125/
- http://cloud.jconcept.fr/

### Utilisation

1. Ouvrez une console PowerShell (éventuellement avec des droits administrateur si
   vous souhaitez aussi purger les magasins de certificats `LocalMachine`).
2. Exécutez le script :

   ```powershell
   .\scripts\refresh-urls.ps1
   ```

3. Ajoutez éventuellement l'option `-SkipBrowserLaunch` pour éviter l'ouverture
   automatique des pages une fois le cache et les certificats supprimés.
