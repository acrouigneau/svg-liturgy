\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 10"
  %copyright = "CLH 189"
}

timeLine = {
  \global
  \key g \major
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  s4 c4./g g/d a:4 a f c/g d:4 d4
  d\breve s4 c g\breve s4 d d\breve c4
}

Soprane = \relative {
  a'8 b
  c4 b16 a b8 a g
  a4. a4 \breathe d,8
  f4 f8 g e g
  a4. ( a4) \bar "||" \break
  \cadenzaOn
  \exportOK fis\breve e8[ fis8] g4
  \bar "|"
  \exportOK g\breve a8[ g8] fis4
  \flexBar
  fis\breve e4
  \bar "|."
}


refrainWords = \lyricmode {
  \GlobalLyrics
  Tu as pris pos -- ses -- sion de ton rè -- gne, Sei -- gneur, Dieu de l’u -- ni -- vers.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Soprane" \Soprane
      \new Lyrics \lyricsto "Soprane" { \refrainWords }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}