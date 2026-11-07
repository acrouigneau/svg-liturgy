\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve g a4 a\breve s d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P8" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \exportOK fis'\breve b a4
      \bar "|"
      \exportOK a\breve e fis4
      \bar "|."
    }
  >>
}