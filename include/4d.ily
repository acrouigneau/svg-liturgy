\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve d:m g4:m
      c\breve g:m d4:m
      f\breve g4:m/f
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "4D" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve f\breve g4
      \bar "|"
      \exportOK g\breve bes\breve a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}