\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 50"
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
    { \global
    \key sol \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn mi4
    \bar "|"
    \stemOff sol\breve \stemOn mi8 sol la4
    \bar "|"
    \stemOff si\breve sol \stemOn la4
    \bar "|"
    \stemOff la\breve sol \stemOn mi4
    \bar "|."
  } >>
}