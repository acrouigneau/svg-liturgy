\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 30"
  tagline = ##f
  %copyright = "Domaj4"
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
    \stemOff sol'\breve \stemOn la4
    \bar "|"
    \stemOff la\breve \stemOn do8 la sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn mi4
    \bar "|."
  } >>
}