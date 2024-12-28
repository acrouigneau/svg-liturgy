\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 26"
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
    \key re \major
    \cadenzaOn
    \stemOff si'\breve la\breve \stemOn si4
    \bar "|"
    \stemOff si\breve la\breve \stemOn sol8 fad4
    \bar "||"
    \stemOff si\breve \flexe \stemOn la4
    \bar "|."
  } >>
}