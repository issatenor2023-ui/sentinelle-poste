# SENTINELLE POSTE — présence du chef de poste

Application web autonome (un seul fichier `index.html`) qui repère le chef de poste à son bureau par la caméra, **directement dans le navigateur** (IA locale, aucune image envoyée), et enregistre automatiquement ses temps de présence et d'absence.

## Utilisation

- **En ligne (Chrome)** : https://issatenor2023-ui.github.io/sentinelle-poste/
- **Hors ligne / fichier local** : téléchargez `index.html` et ouvrez-le dans Chrome. La détection nécessite une connexion Internet au premier chargement (bibliothèques et modèle). Pour la caméra, Chrome peut exiger la version en ligne (HTTPS).

## Fonctionnalités

- Détection de personne en temps réel par **COCO-SSD SSDLite (TensorFlow.js, MobileNet v2)** exécuté sur l'appareil (WebGL).
- Overlay façon vidéo de surveillance : polygone vert translucide et étiquette **ID 1 — PRÉSENT**, qui passe au rouge **ID 1 — ABSENT** quand personne n'est dans la zone du poste.
- **Zone du poste réglable** : on fait glisser les quatre sommets du polygone autour du bureau et de la chaise.
- **Chronométrage automatique** : chaque changement d'état crée une période (heure de début, heure de fin, durée). Temporisation de confirmation pour éviter les faux changements.
- **Tableau de bord du jour** : temps de présence, temps d'absence, taux de présence, nombre d'absences, barre de répartition.
- **Journal d'aujourd'hui** et **historique par jour** (14 jours affichés).
- **Alerte absence prolongée** : bip sonore + vibration + bandeau au-delà du seuil réglable (5 min par défaut).
- **Export CSV** (périodes + synthèse par jour), ouvrable dans Excel.
- **Test sur photo** sans lancer le chronomètre.
- Données conservées sur l'appareil (stockage local du navigateur) ; boutons « Effacer aujourd'hui » et « Tout effacer ».
- Mise en pause automatique quand l'onglet est masqué ou l'écran verrouillé : le temps n'est pas compté pendant ce temps.
- Installable comme application (manifeste PWA).

## Réglages

- Seuil de confiance de détection (0,30 à 0,80 ; 0,40 par défaut).
- Zone du poste (4 sommets déplaçables, réinitialisable).
- Alerte absence prolongée (activée/désactivée, seuil en minutes).

## Limites

La détection repère une **personne** dans la zone, pas l'identité du chef de poste. Elle peut se tromper (manteau sur une chaise, photo, reflet, personne immobile ou masquée). À ne pas utiliser comme seule base pour une sanction ou la paie. Prévenez les personnes concernées et respectez la réglementation vidéo.

## Technique

- `index.html` : toute l'application (interface + logique).
- `model/` : modèle COCO-SSD ssdlite_mobilenet_v2 hébergé localement (chargé depuis jsDelivr/Google si le local échoue).
- `manifest.webmanifest`, `icon-192.png`, `icon-512.png` : support PWA.
