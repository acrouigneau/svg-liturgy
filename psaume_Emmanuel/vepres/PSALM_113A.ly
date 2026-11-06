\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 113 A"
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m f4 d\breve:m e4:m a:m
      a\breve:m g4/a
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK e'\breve a4
      \bar "|"
      \exportOK a\breve \stemUp b8[ g8] a4
      \flexBar
      e\breve d4
      \bar "|."
    }
  >>
}