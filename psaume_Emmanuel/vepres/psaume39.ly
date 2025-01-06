\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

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
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve do\breve sol4
      \bar "|"
      \exportOK sol\breve fa8 sol la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}