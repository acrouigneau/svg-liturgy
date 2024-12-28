\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 120"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \stemOff la'\breve do8[ la8] sol4
      \bar "|"
      \stemOff la\breve sol8 la4
      \bar "||"
      \stemOff la\breve \flexe sol4
      \bar "|."
    }
  >>
}