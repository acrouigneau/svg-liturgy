\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 109"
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
    \key sib \major
    \cadenzaOn \stemUp
    \stemOff sib'\breve do\breve \stemOn sib4 \bar "|"
    \stemOff sib\breve sol\breve \stemOn \stemDown sib8 do \stemUp sib4 \bar "||"
    sib\breve \flexe sol4 \bar "|."
  } >>
}