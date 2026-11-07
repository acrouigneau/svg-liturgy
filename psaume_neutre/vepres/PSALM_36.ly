\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 36"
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
      \key d \major
      \cadenzaOn
      \exportOK a'\breve b\breve fis4
      \bar "|"
      \exportOK fis\breve e\breve fis4
      \bar "|."
    }
  >>
}