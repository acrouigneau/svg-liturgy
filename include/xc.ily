\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve g s8 fis4:m fis\breve:m g s8 d4 d\breve s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4.5 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "XC" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \exportOK a'\breve b e,8 a4
      \bar "|"
      \exportOK a\breve d, e8 fis4
      \flexBar
      a\breve fis4
      \bar "|."
    }
  >>
}