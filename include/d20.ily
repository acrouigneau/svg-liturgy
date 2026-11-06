\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m c d4:m f\breve g s8 a4:m
      a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "D20" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve c\breve a4
      \bar "|"
      \exportOK a\breve g\breve f8 e4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}