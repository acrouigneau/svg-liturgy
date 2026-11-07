\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      b\breve:m d e4:m g\breve a s8 b4:m b\breve:m fis4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P11" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \exportOK b'\breve a\breve b4
      \bar "|"
      \exportOK b\breve a\breve g8 fis4
      \flexBar
      b\breve a4
      \bar "|."
    }
  >>
}