# Flutter Project

## Description

**Flutter Project** est une application Flutter qui permet d'explorer le monde des oiseaux à travers différentes fonctionnalités :
- **Galerie photo** pour visualiser des images d'oiseaux.
- **Événements** liés à la photographie et à la faune.
- **Quiz interactif** pour apprendre à reconnaître les oiseaux.
- **Capture photo** utilisant la caméra de l'appareil.
- **Version web déployée** accessible depuis un serveur Apache.
Le but étant de prendre connaissance du fonctionnement de Flutter et de son déploiement multi-plateforme.

---

## Fonctionnalités

- **Navigation fluide :** Grâce à une barre de navigation réactive.
- **Capture photo :** Prise de photo avec l'aperçu de la caméra, supportée sur Android et Web.
- **Version web accessible :** Déployée sur un serveur Apache avec une adresse IP publique.
- **Galerie d'images capturées :** Slider horizontal pour visualiser les photos prises.

---

## Installation

### Prérequis

1. [Flutter SDK](https://flutter.dev/docs/get-started/install)
2. Android Studio ou Visual Studio Code (avec extensions Flutter/Dart).
3. Un émulateur ou un appareil Android/iOS.
4. Un serveur Apache (pour déployer la version web si nécessaire).

### Étapes d'installation

1. Clonez ce dépôt :
   ```bash
   git clone https://gitlab-etu.ing.he-arc.ch/isc/2024-25/niveau-3/3282-projet-p3-sa-il/262/flutter_project.git
   cd PrettyLittleBirds
   ```

2. Installez les dépendances Flutter :
   ```bash
   flutter pub get
   ```

3. Pour exécuter l'application sur Android/iOS :
   ```bash
   flutter run
   ```

4. Pour exécuter l'application dans un navigateur :
   ```bash
   flutter run -d chrome
   ```

5. Pour générer la version web :
   ```bash
   flutter build web
   ```

---

## Déploiement Web

La version web de l'application a été déployée sur un serveur Apache et est accessible à l'adresse suivante :

```
http://157.26.64.171
```

### Configuration du serveur Apache

Assurez-vous que les fichiers générés par Flutter (dans `build/web`) ont été copiés dans le dossier racine d'Apache (`/var/www/html`).

Ajoutez ces lignes dans votre configuration Apache (par exemple, `apache2.conf` ou un fichier `.htaccess`) :

```apache
<Directory /var/www/html>
    Options Indexes FollowSymLinks
    AllowOverride All
    Require all granted
</Directory>

<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule ^ /index.html [L]
</IfModule>
```

---

## Structure du projet

- `lib/`: Contient le code source principal.
  - `pages/`: Pages principales comme `gallery`, `events`, et `capture_photo`.
  - `widgets/`: Composants réutilisables comme `responsive_scaffold`.
- `assets/`: Images et ressources statiques.
- `doc/api` : Documentation généré automatiquement à l'aide de Dart Doc.
- `build/`: Fichiers générés pour le déploiement (web, APK, etc.).

---

## Fonctionnalités futures

- **Sauvegarde des photos capturées.**
- **Améliorations des performances pour les appareils mobiles.**
- **Intégration avec des bases de données pour des quiz dynamiques.**

---

## Auteur

**Julien Annen**

---

## Licence

Ce projet a été réalisé dans le cadre du projet P3 à l'He-Arc.
Tous droits réservés

---