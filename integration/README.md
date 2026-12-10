# Recette d’intégration

Sur deux copies de travail propres :

1. **offline-liturgy** : partir de `0c0d524`. Copier `assets/hymnaire`, `hymnaire-source`, `docs/hymnaire-corpus.md` et `docs/hymn-attributions.md` aux mêmes chemins. Appliquer les correctifs de `moteur/` avec `git am`, dans l’ordre numérique. Vérifier avec `dart test` et `python3 hymnaire-source/audit-first-strophes.py`.
2. **aelf-flutter** : partir de `fdfec5b`. Appliquer les correctifs de `app/` dans l’ordre numérique. Pour la recette, lier la copie du moteur par un `pubspec_overrides.yaml` local, non versionné, puis lancer `flutter test --dart-define=AELF_PRIVATE_HYMN_PILOT=true`. La recette sur appareil se trouve ensuite dans `docs/recette-hymnaire-ios.md`.

Avant diffusion : convenir d’une révision commune du moteur (l’app suit actuellement la branche `vannes-toulouse`), limiter aux hymnes du bréviaire retenues par les mainteneurs et valider le traitement SVG jour/nuit et des polices sur deux partitions partageant un air. Mesurer ensuite la taille de l’app avant/après ; les 21,8 Mo de SVG bruts dans ce dépôt ne sont pas la taille ajoutée à l’app. Si les SVG livrés changent après optimisation, mettre à jour leurs empreintes et relancer l’audit. Les GABC sont des sources de travail, pas des fichiers à embarquer dans l’app.
