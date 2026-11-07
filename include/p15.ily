\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve d:m g4:m g\breve:m c f4 f\breve g4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "P15" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve f g4
      \bar "|"
      \exportOK bes\breve g a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}