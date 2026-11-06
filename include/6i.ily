\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve d:m g4:m
      g\breve:m bes f4
      f\breve g4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6I" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve f g4
      \bar "|"
      \exportOK g\breve f f4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}
