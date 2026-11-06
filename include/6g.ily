\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve s8 d4:m g\breve:m bes f4 f\breve g4:m/f
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6G" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve g8 f4
      \bar "|"
      \exportOK g\breve d f4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}