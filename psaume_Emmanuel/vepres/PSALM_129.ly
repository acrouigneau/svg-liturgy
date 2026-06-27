\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 129"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi\breve:m s4 la:m6+/mi
      re\breve:7 si4:m mi:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK mi'\breve fad8[ sol] fad4
      \bar "|"
      \exportOK fad\breve mi8[ re] mi4
      \bar "|."
    }
  >>
}