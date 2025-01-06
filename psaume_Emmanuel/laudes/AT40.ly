\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 40"
  tagline = ##f
  %copyright = "CLH16\breve (IEV238)"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key sol \major
      \exportOK si'8^\markup{\italic soliste} si4 do8 do4. do8
      \exportOK si8 si la sol la4. \breathe mi8^\markup{\italic tous}
      sol8 sol16 sol sol8 la la2
      fad8 fad mi re mi2
      \bar "|."
    }
  >>
}
