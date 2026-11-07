\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m d4:m g\breve:m s4 es d\breve:m s4 g:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "I10" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn
      \exportOK g'\breve f4
      \bar "|"
      \exportOK g\breve a8[ bes] g4
      \bar "|"
      \exportOK f\breve d8[ f] g4
      \bar "|."
    }
  >>
}