\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m e4:m/a
      a\breve:m g4
      a\breve:m s8 d4:m/a
      d\breve:m7 s8 a4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box \tiny "Ph2" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve g4
      \bar "|"
      \exportOK a\breve b4
      \bar "|"
      \exportOK a\breve g8 f4
      \bar "|"
      \exportOK a\breve g8 e4
      \bar "|."
    }
  >>
}