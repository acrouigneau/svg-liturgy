\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 143"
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
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve sib \stemOn la8 sol4
    \bar "|"
    \stemOff fa\breve sol \stemOn la8 re,4
    \bar "||"
    \stemOff la'\breve ^\markup{+} \stemOn sol4
    \bar "|."
  } >>
}