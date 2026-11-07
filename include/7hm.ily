\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e\breve:m s4 d d\breve s4 e:m e\breve:m d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "7Hm" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve a8[ g] fis4
      \bar "|"
      \exportOK a\breve fis8[ g] e4
      \flexBar
      b'\breve a4
      \bar "|."
    }
  >>
}