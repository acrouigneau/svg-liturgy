\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 38"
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
    \stemOff si'\breve \stemOn la8 sol4
    \bar "|"
    \stemOff la\breve mi\breve \stemOn sol4
    \bar "||"
    \stemOff si\breve \flexe \stemOn la4
    \bar "|."
  } >>
}