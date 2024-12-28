\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 113 A"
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
      \key sol \major
      \cadenzaOn
      \stemOff mi'\breve la4
      \bar "|"
      \stemOff la\breve \stemUp si8[ sol8] la4
      \bar "||"
      \stemOff mi\breve \flexe re4
      \bar "|."
    }
  >>
}