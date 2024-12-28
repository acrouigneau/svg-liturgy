\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 15"
  tagline = ##f
  %copyright = "Rem3"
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
    \stemOff fa'\breve \stemOn la8 fa4
    \bar "|"
    \stemOff sol\breve \stemOn la8 re,4
    \bar "||"
    \stemOff fa\breve \stemOn mi4
    \bar "|."
  } >>
}