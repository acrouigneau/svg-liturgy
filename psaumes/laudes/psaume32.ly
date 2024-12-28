\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 32"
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
    \key mib \major
    \cadenzaOn
    \stemOff sol'\breve sib \stemOn sol4
    \bar "|"
    \stemOff sol\breve fa  \stemOn mib8 fa4
    \bar "|"
    \stemOff sib\breve do \stemOn sib4
    \bar "|"
    \stemOff sol\breve fa \stemOn mib4
    \bar "|."
  } >>
}