\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 122"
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
    \cadenzaOn
    \stemOff sib'\breve do\breve \stemOn sib4
    \bar "|"
    \stemOff sib\breve la\breve \stemOn sol4
    \bar "||"
    \stemOff sib\breve ^\markup{+} \stemOn sol4
    \bar "|."
  } >>
}