\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve c8 d4:m d\breve:m c f4 f\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "6L" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve g8 f4
      \bar "|"
      \exportOK f\breve g\breve a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}