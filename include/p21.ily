\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m f:m c4:m
      es\breve d:m g4:m
      g\breve:m d4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P21" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK g'\breve as\breve g4
      \bar "|"
      \exportOK bes\breve f\breve g4
      \flexBar
      g\breve f4
      \bar "|."
    }
  >>
}