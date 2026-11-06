\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m d8:m c4
      c\breve s8 f4
      c\breve a:m/c s8 d4:m
      bes\breve s8 c4

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P5" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK bes'\breve a8 g4
      \bar "|"
      \exportOK g\breve f8 a4
      \bar "|"
      \exportOK g\breve a\breve g8 f4
      \bar "|"
      \exportOK f\breve e8 g4
      \bar "|."
    }
  >>
}