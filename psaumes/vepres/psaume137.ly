\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 137"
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
    \key do \major
    \cadenzaOn
    \stemOff la'\breve \stemOn sol4
    \bar "|"
    \stemOff la\breve \stemOn si4
    \bar "|"
    \stemOff la\breve \stemOn sol8 fa4
    \bar "|"
    \stemOff la\breve \stemOn sol8 mi4
    \bar "|."
  } >>
}