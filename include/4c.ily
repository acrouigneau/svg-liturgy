\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s4 e:m7 a\breve:m g4 a:m a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.7 instrumentName = \markup { \box "4C" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve g8[ a] b4
      \bar "|"
      \exportOK a\breve b8[ g] e4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}