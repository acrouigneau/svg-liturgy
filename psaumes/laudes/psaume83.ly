\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 83"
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
    \stemOff fad'\breve \stemOn mi8 fad sol4
    \bar "|"
    \stemOff sol\breve \stemOn la8 sol fad4
    \bar "||"
    \stemOff fad\breve ^\markup{+} \stemOn mi4
    \bar "|."
  } >>
}