\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve g:9 e4:m
      g\breve c s4
      g\breve d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "P20" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve a\breve b4
      \bar "|"
      \exportOK b\breve g\breve e4
      \flexBar
      b'\breve a4
      \bar "|."
    }
  >>
}