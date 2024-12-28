\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 149"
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
    \stemOff la'\breve ^\markup{1} sol\breve \stemOn fa4
    \bar "|"
    \stemOff do'\breve ^\markup{2} sib\breve \stemOn la4
    \bar "|"
    \stemOff re\breve ^\markup{(3)} do\breve \stemOn sib4
    \bar "|"
    \stemOff do\breve ^\markup{(4)} sib\breve \stemOn la4
    \bar "|"
    \stemOff re,\breve ^\markup{5} mi\breve \stemOn fa4
    \bar "|"
    \stemOff do'\breve ^\markup{6} sib\breve \stemOn la4
    \bar "|."
  } >>
}