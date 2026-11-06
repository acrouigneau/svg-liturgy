\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve e4:7 a\breve d e4 a\breve d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.6 instrumentName = \markup { \box "8D-½" }
    }
    \relative
    {
      \global
      \key a \major
      \cadenzaOn
      \exportOK a'\breve b4
      \bar "|"
      \exportOK a\breve fis e4
      \flexBar
      a\breve fis4
      \bar "|."
    }
  >>
}