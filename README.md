# Liturgie des heures − tons des psaumes et cantiques

Tons psalmiques des psaumes et cantiques de la liturgie des heures, pour l'application AELF.

Chaque psaume, cantique ou psaume invitatoire est noté dans un fichier [LilyPond](https://lilypond.org/).
Le script `build.py` en tire une partition SVG qui embarque le MIDI de sa psalmodie : l'application
AELF (via le package `offline_liturgy`) affiche la partition et peut la faire entendre.

## Organisation

| Dossier | Contenu |
|---|---|
| `psaume_neutre/{invitatoires,laudes,vepres}/` | les tons utilisés par l'application : une source `.ly` par psaume, nommée comme dans l'application : `PSALM_109`, `OT_4` (cantique de l'Ancien Testament), `NT_10` (du Nouveau Testament) ; les cantiques ne gardent que leur psalmodie, sans refrain |
| `include/` | les tons partagés (`d38.ily`, `p9.ily`…), `paramGen.ily` (réglages communs) et `psalmody_midi.ily` (production du MIDI) |
| `psaume_Emmanuel/`, `psaumes_paris/` | les sources des séminaires de l'Emmanuel et de Paris, conservées mais plus produites par `build.py` |
| `tests/` | tests de `build.py` |

Les noms de notes sont en notation néerlandaise, celle de LilyPond par défaut : `c d e f g a b`, dièse
`-is` (`fis`), bémol `-es` (`bes`, `es`).

## Produire les partitions

Prérequis : `lilypond` (2.24 ou plus récent) et `svgo` (`npm install -g svgo` ou `brew install svgo`).

```sh
python3 build.py                                           # toutes les sources
python3 build.py psaume_neutre/vepres/PSALM_109.ly          # une seule
python3 build.py --install ../offline-liturgy/assets/svg/psalm-tones
```

Le résultat va dans `build/psalm-tones/NOM.svg` (dossier non versionné). `--install` copie en
plus les partitions dans le dossier indiqué ; seuls les fichiers dont le contenu change sont réécrits.

Pour chaque office, `build.py` lance LilyPond une seule fois sur tous les fichiers, puis svgo
(`svgo.config.js`), et place `fill` et `font-family` sur la racine du SVG. Le MIDI de la psalmodie est
ajouté à la fin, encodé en base64 :

```xml
<svg …> … <metadata id="midi">TVRoZAAAAAYAAQ…</metadata></svg>
```

Tests : `python3 -m unittest discover tests`.

## Psalmodie et MIDI : le marqueur `\exportOK`

Le MIDI ne reprend que la **psalmodie** : les notes écrites sur les lignes qui commencent par
`\exportOK`. `\exportOK` ne produit rien à l'impression (il est défini vide dans `paramGen.ily`) ; il sert
de repère à `include/psalmody_midi.ily`, que `build.py` charge avec l'option `-dinclude-settings`.

```lilypond
\relative {
  \global
  \key bes \major
  \cadenzaOn \stemUp
  \exportOK bes'\breve c\breve bes4      % première cadence : jouée
  \bar "|"
  \exportOK bes\breve g\breve bes8[ c] bes4  % seconde cadence : jouée
  \flexBar
  bes\breve g4 \bar "|."                 % flexe : non jouée
}
```

Dans le MIDI :
- la `\breve` (note de récitation) dure une noire, les autres notes gardent leur durée ;
- une noire de silence sépare deux lignes marquées : une ligne doit donc correspondre à une phrase ;
- le tempo est de 90 à la noire ;
- ni les accords, ni le refrain d'un cantique, ni la flexe ne sont joués.

Une partition sans aucune ligne `\exportOK` est produite sans MIDI, et `build.py` la signale.

## Notation

- [Anti-sèche pour les armures](https://i.pinimg.com/originals/87/b0/93/87b09352c80a7b1d86c1f70f74112797.png)
- [Documentation de LilyPond](https://lilypond.org/doc/v2.24/Documentation/learning/index)
  - [Hauteur des notes](https://lilypond.org/doc/v2.24/Documentation/learning/pitches-and-key-signatures)

## Hymnaire latin

Cette proposition reprend [offline-liturgy n°14](https://github.com/franzoom/offline-liturgy/pull/14), sans modifier cette première revue.

- **Corpus** : 136 hymnes et leurs traductions, [sources et crédits](docs/hymnaire-corpus.md).
- **Partitions** : 188 couples GABC/SVG, variantes comprises. Même sur un air partagé, chaque partition présente la première strophe de l’hymne chantée.
- **Intégration** : [correctifs du moteur](integration/moteur) et [correctifs Flutter](integration/app), dont le bouton à neumes et la préférence de départ en deux commits distincts.

Le bouton alterne entre le français et les versions grégoriennes prévues pour l’office. L’option en mode avancé choisit uniquement la version initiale ; elle est décochée par défaut. Les correctifs réunis ici servent à la relecture : les fusionner dans ce dépôt n’installe rien dans l’app.

## Contrôle et intégration

`python3 hymnaire-source/audit-first-strophes.py` vérifie les premières strophes, les airs repris, les élisions des adaptations et les empreintes des SVG.

Voir la [recette d’intégration](integration/README.md) pour appliquer les correctifs à leurs dépôts respectifs. Les SVG d’origine ne sont pas encore optimisés pour la distribution.

### Distribution facultative des tons sans doublons

Après production ou à partir d'une copie des assets du moteur, comparer et
créer une distribution expérimentale dans un **nouveau dossier** :

```sh
python3 stage-psalm-tones.py build/psalm-tones /tmp/psalm-tones-compact
```

Le manifeste `aliases.json` (version 1) associe chaque nom logique au nom
d'une partition physique présente dans le dossier, sans extension `.svg`.
La table `sha256` porte sur les documents physiques. Un alias ne réunit que
des SVG **intégralement identiques**, MIDI inclus ; aucune note, durée, police,
coordonnée ni couleur n'est changée. La sélection du nom canonique est stable
(ordre lexicographique). Le rapport distingue octets bruts, poids du manifeste
et ZIP déterministe.

Ne pas installer cette distribution dans le moteur antérieur : celui-ci essaie
encore de charger les fichiers par leur nom logique. Déployer d'abord un
résolveur capable de lire les alias, puis seulement remplacer les assets.
Le build et l'installation historiques ne sont pas modifiés.
