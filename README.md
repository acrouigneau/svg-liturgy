# Liturgie des heures − psaumes et cantiques du séminaire de l'Emmanuel

Psalmodie de la maison Notre-Dame de l'Emmanuel pour les psaumes de la liturgie des heures.

Chaque psaume, cantique ou psaume invitatoire est noté dans un fichier [LilyPond](https://lilypond.org/).
Le script `build.py` en tire une partition SVG qui embarque le MIDI de sa psalmodie : l'application
AELF (via le package `offline_liturgy`) affiche la partition et peut la faire entendre.

## Organisation

| Dossier | Contenu |
|---|---|
| `psaume_Emmanuel/{invitatoires,laudes,vepres}/` | une source `.ly` par psaume, nommée comme dans l'application : `PSALM_109`, `OT_4` (cantique de l'Ancien Testament), `NT_10` (du Nouveau Testament) |
| `include/` | les tons partagés (`d38.ily`, `p9.ily`…), `paramGen.ily` (réglages communs) et `psalmody_midi.ily` (production du MIDI) |
| `psaumes_paris/` | les sources du séminaire de Paris, pas encore reprises par `build.py` |
| `tests/` | tests de `build.py` |

Les noms de notes sont en notation néerlandaise, celle de LilyPond par défaut : `c d e f g a b`, dièse
`-is` (`fis`), bémol `-es` (`bes`, `es`).

## Produire les partitions

Prérequis : `lilypond` (2.24 ou plus récent) et `svgo` (`npm install -g svgo` ou `brew install svgo`).

```sh
python3 build.py                                           # toutes les sources
python3 build.py psaume_Emmanuel/vepres/PSALM_109.ly        # une seule
python3 build.py --install ../offline-liturgy/assets/svg/seminaire-emmanuel
```

Le résultat va dans `build/seminaire-emmanuel/NOM.svg` (dossier non versionné). `--install` copie en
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
