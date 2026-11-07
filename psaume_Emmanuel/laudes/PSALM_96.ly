\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 96"
  %copyright = "Domaj9"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      c\breve f4 e\breve:m s4 a:m c\breve g4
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
      \exportOK c''\breve a4
      \bar "|"
      \exportOK g\breve b8[ g] a4
      \bar "||"
      \exportOK c\breve \flexe b4
      \bar "|."
    }
  >>
}