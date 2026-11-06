\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve:m bes \parenthesize f8 c4 d\breve:m g:m s8 d4:m d\breve:m c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "R2-23" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve bes a8 g4
      \bar "|"
      \exportOK f\breve g a8 d,4
      \flexBar
      a'\breve g4
      \bar "|."
    }
  >>
}