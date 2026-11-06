\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 30"
  %copyright = "Domaj4"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      c\breve f4 d\breve:m s4 g4 c\breve s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK g'\breve a4
      \bar "|"
      \exportOK a\breve c8[ a] g4
      \bar "||"
      g\breve \flexe e4
      \bar "|."
    }
  >>
}