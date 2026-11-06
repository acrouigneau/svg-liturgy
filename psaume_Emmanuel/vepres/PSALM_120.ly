\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 120"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s4 e:m
      f\breve s8 a4:m
      a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve c8[ a8] g4
      \bar "|"
      \exportOK a\breve g8 a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}