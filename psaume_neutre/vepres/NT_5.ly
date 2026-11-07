\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 5"
  tagline = ##f
  %copyright = "CLH 173"
}

timeLine = {
  \global
  \key c \minor
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  c\breve:m s4 f:m f\breve:m s4 c:m c\breve:m f4:m
}

sopMusic = \relative c'' {
  \cadenzaOn
  \exportOK g\breve f8[ g] as4 \bar "|"
  \exportOK as\breve g8[ f] g4 \flexBar
  g\breve f4 \bar "|."
}


\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Soprano" { \voiceOne \sopMusic }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}