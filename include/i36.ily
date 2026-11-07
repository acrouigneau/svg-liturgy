\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve s4 d a\breve:m s4 g g\breve d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "I36" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve g8[ b] a4
      \bar "|"
      \exportOK a\breve g8[ fis] g4
      \flexBar
      b\breve a4
      \bar "|."
    }
  >>
}