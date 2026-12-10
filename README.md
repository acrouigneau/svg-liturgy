# svg-liturgy

Sources et partitions grégoriennes pour offline-liturgy.

## Hymnaire latin

Cette proposition reprend [offline-liturgy n°14](https://github.com/franzoom/offline-liturgy/pull/14), sans modifier cette première revue.

- **Corpus** : 136 hymnes et leurs traductions, [sources et crédits](docs/hymnaire-corpus.md).
- **Partitions** : 188 couples GABC/SVG, variantes comprises. Même sur un air partagé, chaque partition présente la première strophe de l’hymne chantée.
- **Intégration** : [correctifs du moteur](integration/moteur) et [correctifs Flutter](integration/app), dont le bouton à neumes et la préférence de départ en deux commits distincts.

Le bouton alterne entre le français et les versions grégoriennes prévues pour l’office. L’option en mode avancé choisit uniquement la version initiale ; elle est décochée par défaut. Les correctifs réunis ici servent à la relecture : les fusionner dans ce dépôt n’installe rien dans l’app.

## Contrôle et intégration

`python3 hymnaire-source/audit-first-strophes.py` vérifie les premières strophes, les airs repris, les élisions des adaptations et les empreintes des SVG.

Voir la [recette d’intégration](integration/README.md) pour appliquer les correctifs à leurs dépôts respectifs. Les SVG d’origine ne sont pas encore optimisés pour la distribution.
