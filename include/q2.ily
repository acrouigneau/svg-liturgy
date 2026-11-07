\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve c f4 f\breve d:m/a g4:m g\breve:m d g4:m g\breve:m c f4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "Q2" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve g a4
      \bar "|"
      \exportOK a\breve f g4
      \bar "|"
      \exportOK bes\breve a bes4
      \bar "|"
      \exportOK bes\breve g a4
      \bar "|."
    }
  >>
}