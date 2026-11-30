\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m c:m/es es4 es\breve d:m s4 g4 g\breve:m c4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.2 \override InstrumentName.Y-offset = #-6.3 instrumentName = \markup { \box "2D" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn
      \exportOK bes'\breve c g4
      \bar "|"
      \exportOK g\breve f d8[ f] g4
      \bar "||"
      bes\breve \flexe g4
      \bar "|."
    }
  >>
}