\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 38"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve a8 g4
      \bar "|"
      \exportOK a\breve e\breve g4
      \bar "||"
      b\breve \flexe a4
      \bar "|."
    }
  >>
}