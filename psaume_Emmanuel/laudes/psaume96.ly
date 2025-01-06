\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 96"
  %copyright = "Domaj9"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      do\breve fa4 mi\breve:m s4 la:m do\breve sol4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK do''\breve la4
      \bar "|"
      \exportOK sol\breve si8[ sol] la4
      \bar "||"
      \exportOK do\breve \flexe si4
      \bar "|."
    }
  >>
}