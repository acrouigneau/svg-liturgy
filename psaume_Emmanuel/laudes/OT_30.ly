\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 30"
  %copyright = "Domaj4"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      do\breve fa4 re\breve:m s4 sol4 do\breve s4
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
      \exportOK sol'\breve la4
      \bar "|"
      \exportOK la\breve do8[ la] sol4
      \bar "||"
      sol\breve \flexe mi4
      \bar "|."
    }
  >>
}