\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve g:m s4 f
      a\breve:m d:m c8 g4:m
      f\breve g4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.6 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "P10" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK f'\breve g\breve a8[ bes] a4
      \bar "|"
      \exportOK a\breve f\breve e8 d4
      \flexBar
      f\breve d4 \bar "|."
    }
  >>
}