\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 84"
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
    \key fa \minor
    \cadenzaOn
    \stemOff lab'\breve \stemOn si8 lab sol4
    \bar "|"
    \stemOff fa\breve \stemOn fa8 lab sol4
    \bar "||"
    \stemOff lab\breve ^\markup{+} \stemOn fa4
    \bar "|."
  } >>
}