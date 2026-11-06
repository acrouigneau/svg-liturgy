\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 129"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e\breve:m s4 a:m6+/e
      d\breve:7 b4:m e:m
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
      \exportOK e'\breve fis8[ g] fis4
      \bar "|"
      \exportOK fis\breve e8[ d] e4
      \bar "|."
    }
  >>
}