\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"
\header {
  %title = "Psaume 129"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup \text { v. 5 }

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
      \key sol \major
      \cadenzaOn
      \stemOff mi'\breve fad8 sol fad4
      \bar "|"
      \stemOff fad\breve mi8 re mi4
      \bar "|."
    }
  >>
}