# SENTINELLE POSTE — présence du chef de poste

Application web autonome qui repère le chef de poste à son bureau par la caméra, **directement dans le navigateur** (IA locale, aucune image envoyée), et enregistre automatiquement ses temps de présence et d'absence. Version 3.1 — signature Editbyidriss2027.

## Utilisation sur PC (Chrome ou Edge)

- **En ligne (recommandé)** : https://issatenor2023-ui.github.io/sentinelle-poste/
  1. Ouvrez le lien dans Chrome ou Edge, autorisez la caméra.
  2. Cliquez sur l'icône d'installation dans la barre d'adresse, ou menu **⋮ → Installer la page comme une application** (Edge : **Applications → Installer ce site comme une application**).
  3. L'application s'ouvre dans sa propre fenêtre et utilise la caméra du PC.
- **Changer de caméra** : si le PC a plusieurs caméras (intégrée, webcam USB, webcam virtuelle), le bouton « Changer de caméra » passe de l'une à l'autre et affiche le nom de la caméra active.
- **Caméra IP** : l'application utilise toute caméra que Windows présente comme une webcam (caméra intégrée, webcam USB, ou caméra IP exposée par une webcam virtuelle). Un flux RTSP brut n'est pas lisible directement par Chrome.
- **Version locale avec lanceur** : téléchargez Sentinelle_Poste_PC_v1.3.zip (dossier pc/), décompressez-le et double-cliquez sur Lancer_Sentinelle_Poste.bat. Le lanceur démarre un petit serveur local sur http://localhost:8765 (nécessaire pour que Chrome autorise la caméra) puis ouvre l'application dans une fenêtre Chrome ou Edge. Laissez la fenêtre noire ouverte pendant l'utilisation. Le moteur et le modèle sont chargés depuis GitHub Pages : une connexion Internet est nécessaire. Un simple double-clic sur le fichier HTML ouvre l'interface, mais Chrome bloque la caméra sur un fichier local (file://).

## Utilisation sur Android

- **En ligne (Chrome)** : https://issatenor2023-ui.github.io/sentinelle-poste/
- **APK Android** : https://github.com/issatenor2023-ui/sentinelle-poste/raw/main/apk/Sentinelle_Poste.apk

## Fonctionnalités

- Détection de personne en temps réel par **YOLOv8n (ONNX, ONNX Runtime Web)** exécuté sur l'appareil dans un Web Worker (WebGPU si disponible, sinon WebAssembly) — aucune image ne quitte l'appareil.
- Overlay façon vidéo de surveillance : polygone vert translucide et étiquette **ID 1 — PRÉSENT**, qui passe au rouge **ID 1 — ABSENT** quand personne n'est dans la zone du poste.
- **Zone du poste réglable** : on fait glisser les quatre sommets du polygone autour du bureau et de la chaise.
- **Chronométrage automatique** : chaque changement d'état crée une période (heure de début, heure de fin, durée). Double confirmation pour éviter les faux changements.
- **Tableau de bord du jour** : temps de présence, temps d'absence, taux de présence, nombre d'absences, barre de répartition.
- **Journal d'aujourd'hui** et **historique par jour** (14 jours affichés).
- **Alerte absence prolongée** : bip sonore + vibration + bandeau au-delà du seuil réglable (5 min par défaut).
- **Export CSV** (périodes + synthèse par jour), ouvrable dans Excel.
- **Test sur photo** avec diagnostic de confiance, sans lancer le chronomètre.
- Données conservées sur l'appareil (stockage local du navigateur) ; boutons « Effacer aujourd'hui » et « Tout effacer ».
- Mise en pause automatique quand l'onglet est masqué ou l'écran verrouillé : le temps n'est pas compté pendant ce temps.
- Installable comme application (manifeste PWA).

## Réglages

- Seuil de confiance de détection (0,30 à 0,80 ; 0,40 par défaut).
- Zone du poste (4 sommets déplaçables, réinitialisable).
- Alerte absence prolongée (activée/désactivée, seuil en minutes).
- Choix de la caméra sur PC : bouton « Changer de caméra » quand plusieurs entrées vidéo sont disponibles.

## Limites

- La détection repère une **personne** dans la zone, pas l'identité du chef de poste. Elle peut se tromper (manteau sur une chaise, photo, reflet, personne immobile ou masquée). À ne pas utiliser comme seule base pour une sanction ou la paie. Prévenez les personnes concernées et respectez la réglementation vidéo.

## Technique

- index.html : toute l'application (interface, logique, code du worker intégré).
- model/yolov8n.onnx : détecteur de personnes YOLOv8n (COCO, classe « person »).
- ort/ : ONNX Runtime Web 1.20.1 (ort.min.js + WebAssembly).
- manifest.webmanifest, icon-192.png, icon-512.png : support PWA.
- pc/ : kit Windows (HTML + lanceur localhost + archive ZIP).

## Version 3.1 hors ligne (Android)

- **APK** : `apk/Sentinelle_Poste_3.1_hors_ligne.apk` (environ 14 Mo). L'application, le moteur ONNX Runtime Web et le modèle YOLOv8n sont embarqués dans l'APK.
- **Aucune permission Internet** : seule la permission caméra est demandée. Après installation, l'application fonctionne sans réseau ; sur téléphone, elle utilise la caméra de l'appareil (la caméra IP n'est pas accessible sans réseau).
- Même signature que les versions précédentes : l'APK s'installe par-dessus l'ancienne version.
- La page `index.html` 3.1 intègre également le moteur et charge le modèle depuis le dossier `model/` voisin ; elle fonctionne en ligne sur GitHub Pages et hors réseau dans l'APK.
