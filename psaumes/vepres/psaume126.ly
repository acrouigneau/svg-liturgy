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
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff sib'\breve la4
      \bar "|"
      \stemOff sol\breve sol4
      \bar "|"
      \stemOff do\breve sib4
      \bar "|"
      \stemOff la\breve sol8 sol4
      \bar "|."
    }
  >>
}