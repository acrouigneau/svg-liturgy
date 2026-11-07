\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve bes:7 c4
      g\breve:m c/g f4
      f\breve bes a4:m
      f\breve c f4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P9" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK f'\breve a\breve g4
      \bar "|"
      \exportOK g\breve bes\breve a4
      \bar "|"
      \exportOK a\breve d\breve c4
      \bar "|"
      \exportOK a\breve g\breve f4
      \bar "|."
    }
  >>
}