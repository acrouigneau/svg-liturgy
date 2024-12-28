\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 111"
  tagline = ##f
  %copyright = "JBM"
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
    la'\breve sol8 fa4 \bar "|"
    sol\breve re fa4 \bar "||"
    la\breve \flexe sol4 \bar "|."
  } >>
}