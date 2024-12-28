\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 112"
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
      \stemOff si'\breve la8 do4
      \bar "|"
      \stemOff si\breve sol si8 la4
      \bar "||"
      \stemOff si\breve \flexe la4
      \bar "|."
    }
  >>
}