\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 126"
  tagline = ##f
  %copyright = "MdP"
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
    sib'\breve la4
    \bar "|"
    sol\breve sol4
    \bar "|"
    do\breve sib4
    \bar "|"
    la\breve sol4 ( sol)
    \bar "|."
  } >>
}