\version "2.24.3"
\include "../../include/paramGen.ily"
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
      re\breve:m s8 sib4 sol\breve:m \parenthesize s8 re4:m re\breve:m la4:m/re
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK fa'\breve la8 fa4
      \bar "|"
      \exportOK sol\breve la8 re,4
      \bar "||"
      fa\breve \flexe mi4
      \bar "|."
    }
  >>
}