\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve bes:9 c4
      c\breve s8 f4
      f\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P6" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve c\breve g4
      \bar "|"
      \exportOK g\breve f8 a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}