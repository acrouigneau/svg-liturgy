#(set-global-staff-size 19)
#(ly:set-option 'point-and-click #f)

\paper{
  top-margin = 10\mm
  left-margin = 15\mm

  ragged-last-bottom = ##t
  ragged-bottom = ##t

  indent = 0\mm
  print-page-number = ##f
  tagline = ##f

  system-system-spacing =
  #'((padding . 2)
     (basic-distance . 1)
     (minimum-distance . 0)
     (stretchability . 3))

  #(define fonts
     (make-pango-font-tree "Linux Libertine"
                           "Linux Biolinum"
                           "DejaVu Sans Mono"
                           (/ staff-height pt 20)))
}

global = {
  \override Score.BarNumber.break-visibility = ##(#f #f #f)  %numéros de mesures invisibles
  \override Staff.NoteHead.style = #'altdefault   %carrés en ancienne notation avec 2 barres
  \override Score.MetronomeMark.X-offset = #0 %mettre l'indication de tempo le plus près de la portée.
}

GlobalLyrics = {
  \set fontSize = 0.15
  \override Score.PaperColumn.keep-inside-line = ##f %accélère les calculs en supprimant des vérification de dépassement de marge par le texte
  \override LyricText.self-alignment-X = #CENTER
  \override Lyrics.LyricSpace.minimum-distance = #0.9  %permet que les syllabes ne soient pas trop proches
  \override Lyrics.LyricHyphen.minimum-distance = #0.5   %permet le décalage des syllabes pour que les tirets soient visibles

  \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #1  % décaler un peu les paroles de la partition
  \override VerticalAxisGroup.nonstaff-unrelatedstaff-spacing.padding = #1

  %ces 2 paramètres gèrent les numérotations de couplet
  %pour qu'elles soient répétées à chaque ligne automatiquement.
  \override InstrumentName.font-size = #-0.2
  \override InstrumentName.font-series = #'bold
  \set lyricMelismaAlignment = #CENTER  %lorsqu'il y a une syllabe sur plusieurs notes, aligner sur la première note pour laisser la place du tiret (mélisme)
}

chExceptionMusic = {
  <c e f>1-\markup { \super "4" } %change la numérotation des accords "sus4" en seulement "4"
  <c d >1-\markup { \super "2" }
  <cis e g>1-\markup { \super "dim" } %change la numérotation des accords "0" en "dim"
  <cis e g bes>1-\markup { \super "dim7" } %change la numérotation des accords "0 barré" en "dim"
  <c d f>1-\markup { \super "2/4" }
  <c e f a>1-\markup { \super "4/6" }
}
chExceptions = #(append
                 (sequential-music-to-chord-exceptions chExceptionMusic #t)
                 ignatzekExceptions)

GlobalChords = {
  \override ChordName.font-size = #-.7
  \frenchChords
  \set majorSevenSymbol = \markup { 7M }
  \set chordNameExceptions = #chExceptions
  \set ChordNames.midiInstrument = #"string ensemble 1"
  \set Staff.midiMaximumVolume = 0.5
}

leftbrace = \markup {
  %permet de mettre une accolade quand le refrain est sur 2 lignes.
  \override #'(font-encoding . fetaBraces)
  \lookup "brace80"
}

deuxCroches = {
  %permet un ligature toutes les 2 croches
  \set Timing.beamExceptions = #'()
  \set Timing.baseMoment = #(ly:make-moment 1/4)
  \set Timing.beatStructure = 1,1,1,1
}

TextTransparent = {
  \hide LyricText
  \hide LyricHyphen
}

TextNormal = {
  \undo \hide LyricText
  \undo \hide LyricHyphen
}

norm = {
  \revert Lyrics.LyricText.font-shape
  \revert Lyrics.LyricText.font-series
  \set fontSize = 0.15
}

bold = {
  \norm
  \override Lyrics.LyricText.font-series = #'bold
  \set fontSize = -0.35
}

italic = {
  \norm
  \override Lyrics.LyricText.font-shape = #'italic
}

stemOff = {}
stemOn  = \undo \stemOff
flexe = ^\markup{ \bold "+" }

smallStaff = { \magnifyStaff #5/7 }

centreTxt = { \once \override LyricText.self-alignment-X = #CENTER }
gaucheTxt = { \once \override LyricText.self-alignment-X = #LEFT }
droiteTxt = { \once \override LyricText.self-alignment-X = #RIGHT }

centreTxtPerm = {  \override LyricText.self-alignment-X = #CENTER }
gaucheTxtPerm = { \override LyricText.self-alignment-X = #LEFT }

hideStem = \override Stem.transparent = ##t
showStem = \override Stem.transparent = ##f

titrePartie =
#(define-scheme-function (texte) (string?)
   #{  \markup { \sans \bold #texte }
   #})

numerotation =
#(define-scheme-function (num) (string?)
   #{  \set shortVocalName = #num  \override InstrumentName.X-offset = \decalageNumCouplet \set stanza = #num
   #})

#(define-markup-command (arrow-at-angle layout props angle-deg length )
   (number? number? )
   (let* (
           (PI-OVER-180 (/ (atan 1 1) 34))
           (degrees->radians (lambda (degrees) (* degrees PI-OVER-180)))
           (angle-rad (degrees->radians angle-deg))
           (target-x (* length (cos angle-rad)))
           (target-y (* length (sin angle-rad))))
     (interpret-markup layout props
                       (markup
                        #:translate (cons (/ target-x 2) (/ target-y 2))
                        #:rotate angle-deg
                        #:translate (cons (/ length -2) 0)
                        #:concat (#:draw-line (cons length 0)
                                              #:arrow-head X RIGHT #t )))))
