\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 96"
  tagline = ##f
  %copyright = "Domaj9"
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
    \stemOff do''\breve \stemOn la4
    \bar "|"
    \stemOff sol\breve \stemOn si8 sol la4
    \bar "||"
    \stemOff do\breve ^\markup{+} \stemOn si4
    \bar "|."
  } >>
}