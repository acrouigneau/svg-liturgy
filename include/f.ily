\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve s4. e4:m b\breve:m c4 d g\breve d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "F" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve a8[ b c] b4
      \bar "|"
      \exportOK b\breve g8[ e] a4
      \flexBar
      b\breve a4
      \bar "|."
    }
  >>
}