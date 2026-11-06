\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve s8 d4:m g\breve:m bes f4 f\breve g4:m/f
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "JBM" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve g8 f4
      \bar "|"
      \exportOK g\breve d\breve f4
      \bar "||"
      a\breve \flexe g4
      \bar "|."
    }
  >>
}