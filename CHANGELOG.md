# Backdraft - historique des modifications

## 1.3.1 (25 déc. 2026)
- Une taille de fenêtre changée à la main (menu Plugin Size ou coin tiré à la souris) vaut tant que la session est ouverte, même si la fenêtre est fermée puis rouverte. Elle n'est plus enregistrée : à la réouverture du projet, la fenêtre est à la taille par défaut.

## 1.3.0 (25 déc. 2026)
- La fenêtre s'ouvre tout de suite à la bonne taille : la taille par défaut choisie, jamais une autre avant.
- Une taille changée dans une fenêtre (menu Plugin Size ou coin tiré à la souris) est gardée, à la taille exacte, et enregistrée avec le projet.
- Default Size : une taille par défaut pour ce plugin (This Plugin) ou pour tous les plugins NINE HANDS | DSP (All My Plugins). Le dernier choix gagne : il s'applique à toutes les fenêtres, dans tous les projets.
- Un preset rappelé ou une annulation ne change jamais la taille d'une fenêtre.

## 1.2.0 (25 déc. 2026)
- Nouvelle page EDIT dans l'écran (bouton EDIT à côté de RESET) : six réglages fins de la montée, tous automatisables et assignables en MIDI.
  - DECAY : longueur de la queue (50 à 200 %).
  - TONE : montée plus sombre ou plus brillante.
  - CURVE : montée précoce, régulière ou tardive.
  - GAP : court silence (jusqu'à 250 ms) entre la fin de la montée et la phrase ; le fichier garde sa longueur calée sur le tempo.
  - WIDTH : largeur stéréo, de mono à très large.
  - LEVEL : niveau de crête du riser (-24 à 0 dB).
- CAPTURE automatique : un clic arme la capture, l'enregistrement démarre tout seul quand le son arrive (l'attaque n'est jamais coupée) et s'arrête tout seul après 1,2 s de silence. Un nouveau clic annule ou arrête. Les deux automatismes se désactivent dans le menu > Capture.
- Écoute solo : pendant LISTEN, le son de la piste s'efface pour n'entendre que le riser puis la phrase (menu > Listen Solo pour revenir au mélange).
- Grille de temps sous la montée (un trait par temps, plus marqué à chaque mesure) et tempo du projet affiché sous REVERSE.
- Double-clic sur la montée : écoute.
- Grave du riser nettoyé et queue de reverb plus douce et plus dense.
- Presets d'usine retravaillés avec les nouveaux réglages.
- Correction : le choix du mode s'affichait sans nom dans le DAW ; il s'appelle maintenant « Vocal » / « Instrument ».
- Noms des réglages avec une majuscule à chaque mot (Reverse Length, Lo-Fi…).
- Plus de cadre autour du bouton de sauvegarde, de la barre de presets ni du bouton DRAG.

## 1.1.4 (25 déc. 2026)
- Barre de presets : les flèches ◀ ▶ restent toujours affichées, même pendant un réglage, et un clic agit aussi à ce moment-là.
- Le menu des presets s'ouvre centré sur la barre.
- L'écran des presets n'est plus jamais vide.
- Taille par défaut de la fenêtre : elle est gardée dans tous les cas (projet rouvert, chaîne ou preset rappelé), et les fenêtres déjà ouvertes la suivent.
- Un clic sur le nom du preset ouvre le menu des presets (il ne répondait pas).
- Potards toujours nets en rotation (plus de flou).
- Menus communs avec une majuscule à chaque mot.

## 1.1.3 (20 déc. 2026)
- Nom de fabricant « Nine Hands DSP » au lieu de « NINE HANDS | DSP » : REAPER range désormais le plugin dans le dossier « Nine Hands DSP » (il coupait l'ancien nom au « | » et affichait « NINE HANDS »). Les projets existants retrouvent le plugin normalement.

## 1.1.2 (18 déc. 2026)
- Repris du NAS : à chaque ouverture d'un projet, d'une chaîne ou d'un preset, la fenêtre s'ouvre à la taille par défaut choisie ; une taille choisie pour une seule fenêtre reste valable jusqu'à la fermeture de REAPER.

## 1.1.1 (30 nov. 2026)
- Taille de la fenetre : a chaque ouverture d'un projet, d'une chaine ou d'un preset, la fenetre s'ouvre a la taille par defaut choisie (clic droit > Plugin size > Default size). Une taille choisie pour une seule fenetre reste valable jusqu'a la fermeture de REAPER.

