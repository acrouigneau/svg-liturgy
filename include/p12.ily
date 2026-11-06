\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m c:m7 f4
      c\breve:m f:4 g4:m g\breve:m d4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6 instrumentName = \markup { \box "P12" }
    }
    \relative
    {
      \global
      \key g \minor
      \cadenzaOn
      \exportOK g'\breve bes\breve a4
      \bar "|"
      \exportOK c\breve bes\breve g4
      \flexBar
      g\breve f4 \bar "|."
    }
  >>
}