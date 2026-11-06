\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve c4 d\breve:m c f4 bes\breve \parenthesize f8 c4 c\breve d:m c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "Q3" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve c4
      \bar "|"
      \exportOK f,\breve g a4
      \bar "|"
      \exportOK bes\breve a8 g4
      \bar "|"
      \exportOK g\breve f g4
      \bar "|."
    }
  >>
}