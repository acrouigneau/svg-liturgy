\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 116"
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
    \stemOff sol'\breve \stemOn fad8 mi re4
    \bar "|"
    \stemOff la'\breve \stemOn sol8 mi sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn mi4
    \bar "|."
  } >>
}