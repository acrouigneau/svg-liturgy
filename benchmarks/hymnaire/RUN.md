# Benchmark SVG hymnaire

Comparaison des deux révisions publiques de `franzoom/svg-liturgy` : référence `62f79a2202c1b2873c8badfea40bb0bae0dddb77`, variante PR #3 `3b12531` (SHA intégral ci-dessous). Ne téléchargez ni ne republiez les fichiers de chant par ce rapport ; les scripts utilisent un clone local existant.

Reproduction :
```sh
git clone https://github.com/franzoom/svg-liturgy.git svg
git -C svg fetch origin refs/pull/3/head:refs/heads/compact
git -C svg archive 62f79a2 assets/hymnaire | tar -xf -
mv assets/hymnaire original; rmdir assets
git -C svg archive compact assets/hymnaire | tar -xf -
mv assets/hymnaire compact; rmdir assets
python benchmark_rsvg.py
python summarize.py
```

Le proxy indépendant librsvg 2.60.0/Cairo 1.18.4 : 3 sous-processus par variante et largeur, même ordre pseudo-aléatoire au sein de chaque paire, inversion de l'ordre variante au 2e essai, 188 fichiers × 393/768 px × 3. Mesure `perf_counter_ns` par parse et rendu, rendu froid = premier sur handle frais, chaud = médiane des deux suivants ; total CPU du processus séparé. Les fichiers sont chargés en mémoire avant chronométrage, le RSS maximal après chargement est noté à part ; différence de RSS totale contient donc le poids brut des entrées en mémoire et ne représente PAS un gain mémoire app. Hash SHA256 des pixels ARGB premultipliés du moteur, vérification dimensions et déterminisme des trois rendus. La mise en page effective d'un appareil iOS peut différer. Aucune conclusion chiffrée iPhone.

Flutter : Flutter 3.50.1, flutter_svg 2.4.0, versions exactes copiées du lock de aelf-flutter master `e7c5c7d6`. Le test utilise directement le loader `SvgStringLoader`, cache vidé pour chaque nouvelle entrée ; mesure compilation à froid (compute/isolate), compilation réchauffée par cache, `vg.loadPicture` sur les bytes déjà compilés, peinture/raster `Picture.toImage` à largeur 393/768, SHA256 RGBA. Les résultats incluent la taille des bytes vectoriels compilés et les mesures de RSS, non directement transposables à iPhone. Compile/cache/décodage et raster sont séparés. Les autres processus exécutés sur la machine peuvent perturber le temps mur ; comparer les médianes de plusieurs paires de runs et pas un échantillon isolé.

```sh
cd flutter_bench
flutter pub get
for width in 393 768; do
  for run in 0 1 2; do
    if [ "$run" = 1 ]; then folders="compact original"; else folders="original compact"; fi
    for folder in $folders; do
      flutter test --no-pub --reporter expanded --dart-define=CORPUS=$folder --dart-define=WIDTH=$width --dart-define=RUN=$run test/svg_benchmark_test.dart
    done
  done
done
cd ..; python summarize.py
```

Résultats : fichiers `*-results.json` et `flutter-*.json`, `summary-*.txt`. Les mesures ne prouvent ni le poids IPA installé ni la réactivité d'un téléphone réel. Le rendu prouve seulement l'identité visuelle des deux variantes, pas l'exactitude de la source musicale elle-même.

SHA compact : `3b125313171adc0a671f6e5db47fbeb592be74ff`

## Compilateur isolé

`compiler.dart` reproduit le coeur du loader Flutter (`vector_graphics_compiler.encodeSvg` 1.3.4, mêmes optimisations désactivées, thème par défaut). Le compiler tourne dans le processus Dart au lieu de `compute`, un échauffement est exclu. Trois processus alternés par variante. Il permet de distinguer coût du compilateur et coût isolate/cache. Utiliser le fichier de configuration des paquets généré par `flutter pub get` dans le projet de benchmark (`flutter_bench/.dart_tool/package_config.json`) ; il verrouille `vector_graphics_compiler` à 1.3.4. Exécuter `dart --packages=flutter_bench/.dart_tool/package_config.json compiler.dart original 0` (puis les deux variantes, numéros 0, 1, 2). Les versions du verrou minimal Flutter sont incluses. Les valeurs sont dans `compiler-*.json`. Le RSS du processus JIT varie et ne doit pas servir de mesure absolue de mémoire Flutter/iOS.

Contrôle exact des binaires : `dart --packages=compiler_package_config.json compiler.dart original 99 vec-original` puis la même commande `compact 99 vec-compact`, `python check_compiled_vectors.py`. Le test de catalogue est `python check_catalogue.py`. L'archive ne contient volontairement aucun score ni les `.vec` générés. Les chemins de la configuration du compilateur doivent être adaptés au clone et au cache local avant ces commandes.
