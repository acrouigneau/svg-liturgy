\version "2.24.3"
\include "../../include/paramGen.ily"



\header {
  %title = "Cantique de l'Ancien Testament 15"
  tagline = ##f
  %copyright = "Rem3"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve:m s8 bes4 g\breve:m \parenthesize s8 d4:m d\breve:m a4:m/d
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK f'\breve a8 f4
      \bar "|"
      \exportOK g\breve a8 d,4
      \bar "||"
      f\breve \flexe e4
      \bar "|."
    }
  >>
}