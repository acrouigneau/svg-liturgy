\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 94"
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
    \global
    \key re \major
    \cadenzaOn
    \stemOff re'\breve ^\markup { 1 } fad\breve \stemOn la4
    \bar "|"
    \stemOff la\breve ^\markup { 2 } si\breve \stemOn la4
    \bar "|"
    \stemOff la4^\markup { 3 } fad\breve sold\breve \stemOn fad4
    \bar "|"
    \stemOff fad4^\markup { 4 } mi fad\breve \stemOn re4
    \bar "|"
    \stemOff si4^\markup { (5) } re mi\breve \stemOn re4
    \bar "|"
    \stemOff re4^\markup { (6) } sol mi\breve \stemOn re4
    \bar "|."
  } >>
}