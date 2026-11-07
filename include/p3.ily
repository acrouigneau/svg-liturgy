\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve g c4 g\breve b:m d4 d\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P3" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK a'\breve b\breve g4
      \bar "|"
      \exportOK g\breve fis\breve a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}