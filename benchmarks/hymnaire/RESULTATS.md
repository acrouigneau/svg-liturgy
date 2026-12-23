# Hymnaire : mesurer plutôt que supposer

23 décembre 2026. Comparaison des 188 scores de `franzoom/svg-liturgy` originaux (`62f79a2202c1b2873c8badfea40bb0bae0dddb77`) et PR #3 (`3b125313171adc0a671f6e5db47fbeb592be74ff`). Aucune modification de partition ni inclusion de contenu musical dans ce benchmark. 83 SVG modifiés dans #3, 105 fichiers strictement identiques.

## Décision

**Ne pas fusionner la variante compacte en prétendant un gain de rendu ou de mémoire.** C'est un gain de stockage démontré : les SVG pèsent 21 763 259 → 11 657 979 octets (-46,4 %), et leur ZIP-9 (mêmes noms, fichiers SVG seuls) 3 768 887 → 2 549 268 octets (-32,4 %, soit 1,22 Mo économisés). Ce n'est pas le poids installé sur iPhone.

Le test déterminant : **les 188 fichiers vector_graphics compilés sont exactement identiques, octet pour octet**, et totalisent 10 989 568 octets pour chaque variante. Cela implique que le renderer Flutter reçoit les mêmes instructions après compilation ; il n'y a pas de raison d'en déduire un gain de rendu/mémoire SVG. Sur trois processus Dart alternés, la compilation seule (options exactes de flutter_svg) ne montre pas de gain systématique : médiane des corpus 2,689 → 3,409 s, mais témoins inchangés également variables. Pour les 83 modifiés, 1,155 → 1,382 s ; ratio normalisé par le temps des 105 témoins 1,129 / 0,877 / 1,277. Les écarts ne sont pas un effet garanti sur téléphone.

La variante est donc compatible visuellement et envisageable en **génération à la préparation des assets**, en conservant les originaux de référence et le catalogue/empreintes, après clarification des droits. Cela évite de polluer l'historique Git avec une seconde représentation du même chant. Ne pas embarquer dans la version de janvier sans les licences et la recette de l'intégration.

**Priorité d'optimisation runtime :** cache de compilation stable, chargement à la demande, références de fichier stables, rendu paresseux. Le vrai loader mesure un coût froid de plusieurs secondes pour l'ensemble du corpus, tandis qu'il rend les bytes cachés en quelques millisecondes pour le corpus entier. Éviter la recompilation au retour d'un panneau. Ne pas précompiler tout en `.vec` uniquement pour gagner du temps : ZIP-9 du corpus `.vec` = 5 823 370 octets, plus de 2× le ZIP du SVG compact. Une précompilation ciblée de partitions effectivement lentes sur iPhone pourrait être envisagée et mesurée ; le format binaire est versionné par le renderer, et la source SVG reste utile à l'export.

## Méthodes indépendantes

- librsvg 2.60.0/Cairo 1.18.4 : 3 paires de processus, à 393 et 768 px. 1128 comparaisons de pixels (188 fichiers × 2 largeurs × 3), **zéro différence**. Mesure à part du temps parsing/raster et RSS. Dans ce moteur proxy, certains rendus compacts prennent plus de temps ; ce n'est pas Flutter. À 768 px et sur 83 modifiés, médiane parsing 384→272 ms, raster 405→528 ms. L'incrément de RSS après chargement de toutes les entrées est globalement stable. Les différences de RSS total incluent les bytes sources en mémoire ; un chargement réel à la demande ne les accumule pas.
- Compilateur Dart exact `vector_graphics_compiler` 1.3.4, mêmes réglages que flutter_svg, sans compute : 3 processus alternés par variante; taille compilée identique fichier à fichier; puis un passage indépendant avec fichiers `.vec` comparés byte-à-byte (CSV de hashes). Médiane, témoins et limites décrits ci-dessus.
- Flutter réel : test `SvgStringLoader` de `flutter_svg` 2.4.0, Flutter 3.50.1, Linux tester, version verrouillée dans aelf-flutter `e7c5c7d6`; `vg.loadPicture`, `Picture.toImage`, cache froid et chaud, pixels RGBA et RSS. Mesures mur hétérogènes (machine partagée avec d'autres travaux, JIT, isolation, GC et données intercalées). Les mesures sont comparatives, la fidélité des pixels est un résultat déterministe. Aucun iPhone réel testé.

## Flutter 393 px (3 paires, 564 comparaisons)

| Étape, corpus 188 | Original médiane | Compact médiane |
|---|---:|---:|
| Compilation froide | 4 282 ms | 5 252 ms |
| Cache compilation préchauffé | 3,86 ms | 8,11 ms |
| Décodage picture sur cache | 417 ms | 500 ms |
| Premier raster | 402 ms | 512 ms |
| Deuxième raster | 387 ms | 532 ms |

0 différence de pixels. Sur 83 scores modifiés seuls, compilation 1 993 → 2 084 ms, ratios normalisés par témoins inchangés 1,283 / 0,877 / 1,012 (aucun gain établi). Médiane RSS de pic échantillonné 200,8 → 194,5 Mo avec fortes fluctuations selon processus ; mémoire compilée identique et aucune conclusion iPhone. Les variations raster malgré binaires identiques doivent être attribuées prudemment à la charge/GC/contexte, pas à une nouvelle géométrie.

Contrôle de reproductibilité supplémentaire : exécution du script `prepare-compact-svgs.py` de la référence sur le corpus original dans un dossier vide ; `diff -qr` par rapport à la PR #3 retourne 0, aucune différence sur scores, catalogue et traductions. L'inventaire des entrées reste 136 hymnes, 170 occurrences, 83 partitions, 103 adaptations de partitions et 2 modèles photographiés (188 scores). Il n'est donc pas nécessaire de conserver une seconde copie des 83 SVG générés dans Git : la génération est reproductible.

Machine : Linux x86_64 Debian 13, CPU déclaré AMD EPYC 9V74, Flutter test headless. Ni appareil iOS ni version release installée. Les 3 passages par variante ne constituent pas une étude statistique de latence ; ils donnent une distribution indicative, avec 105 témoins inchangés. Pour trancher une performance physique, mesurer sur iPhone en release la première ouverture et le retour d'une partition lourde (par exemple Dies irae) puis une partition courte, plusieurs fois, traçage mémoire hors test harness ; comparer un binaire app réel identique sauf assets. Ne pas modifier la présentation en fonction des mesures mur de cette VM.

Catalogues : vérification des 188 empreintes SHA256 dans chacun des deux arbres. Après retrait des seuls champs `sha256` des sections partitions, partitions adaptées et modèles photos, leurs JSON sont égaux. Aucun texte, identifiant, ordre de strophe, note ou usage liturgique n'a changé dans cette seule variante. Cette constatation ne valide pas en soi l'exactitude musicale de l'original.

À 393 px, médiane par partition froide 14,265→15,419 ms ; P95 des médianes par partition 32,927→36,748 ms (188). Parmi les 83 modifiées : P50 14,437→15,479 ms, P95 33,824→41,769 ms. Cache chaud : P50 ~0,015–0,016 ms et P95 0,019 ms des 2 côtés. Ordre de grandeur suffisant pour préférer une gestion stable du cache plutôt que des déductions de performance à partir du poids SVG. Les métriques P95 portent sur la distribution des médianes des fichiers, non sur une série de latences d'utilisateurs.

ZIP-9 des **190 fichiers complets** (188 SVG + catalogue et traductions) : 3 876 393→2 656 778 octets ; poids brut 22 375 593→12 270 313 octets. Cela explique les chiffres arrondis 3,9→2,7 Mo initialement donnés dans #3. Le chiffre SVG seul du tableau est plus précis pour isoler l'effet de la transformation.

## Flutter 768 px (3 paires, 564 comparaisons)

| Étape, corpus 188 | Original médiane | Compact médiane |
|---|---:|---:|
| Compilation froide | 5 488 ms | 5 046 ms |
| Cache compilation préchauffé | 12,47 ms | 5,69 ms |
| Décodage picture sur cache | 503 ms | 537 ms |
| Premier raster | 674 ms | 648 ms |
| Deuxième raster | 966 ms | 638 ms |

0 différence de pixels. Parmi 83 scores modifiés seuls, compilation 2 102→2 171 ms ; ratios normalisés 1,255 / 0,674 / 1,494 (médiane +25,5 %, mais plus dispersés). Médiane des pics RSS échantillonnés 215,4→220,6 Mo, l'inverse de 393 px : gain mémoire non établi. Distribution des médianes de fichiers parmi les 83 modifiés : P50 15,014→14,145 ms ; P95 31,533→28,973 ms. Cache chaud P50 0,015→0,016 ms. Les résultats s'inversent selon largeur, process et métrique ; aucun signal de gain runtime global robuste. La certitude est la sauvegarde de taille compressée et l'identité des partitions.

## Bilan final des vérifications

- 12/12 exécutions du test Flutter réussies : 3 paires par largeur × 2 largeurs, 188 fichiers × 6 paires = **1128 comparaisons Flutter, zéro divergence** (pixels et dimensions), et 1128 comparaisons librsvg indépendantes, zéro divergence. Chaque score est rasterisé 2 fois par exécution Flutter avec vérification de déterminisme. Taille vectorielle identique à chaque fichier et passage, et indépendant contrôle des 188 binaires compilés byte-à-byte réussi.
- 6 processus Dart compiler indépendants ; 2 passages de compilation/export pour égalité binaire ; génération compact reproductible, catalogues égaux hors empreintes, toutes empreintes valides.
- Archive limitée aux scripts, rapport, hashes, résultats bruts et logs ; **aucun SVG de chant ni binaire .vec inclus**. Les partitions restent dans leur dépôt d’origine et leur provenance/droits restent à traiter avant intégration.
