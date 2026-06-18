\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 113 A"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m fa4 re\breve:m mi4:m la:m
      la\breve:m sol4/la
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK mi'\breve la4
      \bar "|"
      \exportOK la\breve \stemUp si8[ sol8] la4
      \bar "||"
      mi\breve \flexe re4
      \bar "|."
    }
  >>
}