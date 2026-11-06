
\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      es\breve f:m g4:m c\breve:m f:m es4 es\breve es4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D29" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK bes'\breve c\breve g4
      \bar "|"
      \exportOK g\breve f\breve g4
      \flexBar
      bes\breve g4
      \bar "|."
    }
  >>
}