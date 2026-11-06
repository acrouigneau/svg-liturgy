\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve c4 a\breve:m d8 g4 g\breve s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.4 \override InstrumentName.Y-offset = #-5.4 instrumentName = \markup { \box "Ps71" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK d'\breve e4
      \bar "|"
      \exportOK g\breve fis8 g4
      \flexBar
      d\breve b4
      \bar "|."
    }
  >>
}