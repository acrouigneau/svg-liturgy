\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 120"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m s4 mi:m
      fa\breve \parenthesize mi8:m la4:m
      la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve do8[ la8] sol4
      \bar "|"
      \exportOK la\breve sol8 la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}