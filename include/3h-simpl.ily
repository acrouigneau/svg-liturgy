\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s e4:m
      f\breve e:m a4:m
      a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "3Hs" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve c\breve b4
      \bar "|"
      \exportOK a\breve g\breve e4
      \flexBar
      a\breve g4 \bar "|."
    }
  >>
}