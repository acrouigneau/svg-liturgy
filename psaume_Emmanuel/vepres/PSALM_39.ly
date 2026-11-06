\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 39"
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
      \key f \major
      \cadenzaOn
      \exportOK a'\breve c\breve g4
      \bar "|"
      \exportOK g\breve f8 g a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}