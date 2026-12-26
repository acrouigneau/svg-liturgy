# Supplément sanctoral — candidat de recette
183 gravures issues du PDF et des photographies fournis. Les six strophes ayant une répartition éditoriale de neumes sont identifiées dans `provenance.json` et dans le catalogue. Le contrôle Gregorio/Exsurge couvre 212 strophes et 10 065 notes, sans divergence musicale non expliquée. Aucun scan brut n'est inclus ; la traduction française éditoriale de Hæ féminæ est exclue. Les 188 gravures historiques et toutes leurs entrées restent inchangées. Les 20 attributs CSS de taille de police retirés après vectorisation ne changent aucun pixel du rendu Inkscape à 600 px ; les 183 fichiers ont été décodés et rasterisés par Flutter.

Le MIDI est un guide de travail de la première strophe uniquement, non un enregistrement ni une édition officielle. Les données de suivi restent liées au texte exact de chaque partition, même lorsque plusieurs partitions partagent une piste audio. Pas de modification des autres branches.

Les 80 fichiers MIDI bruts ne sont pas dupliqués dans Git : `playback.json` contient ces mêmes octets MIDI encodés en base64, indexés par empreinte. Les tests de lecture PCM utilisent uniquement ce pack JSON.
