\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve:m s4 c:m des\breve s4 c f\breve:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.3 instrumentName = \markup { \box "A(-1t)" }
    }
    \relative
    {
      \global
      \key f \minor
      \cadenzaOn
      \exportOK as'\breve bes8[ as] g4
      \bar "|"
      \exportOK f\breve f8[ as] g4
      \flexBar
      as\breve f4
      \bar "|."
    }
  >>
}
