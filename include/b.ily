\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m s4 f:m f\breve:m g4:m c:m c\breve:m f4:m/c
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "B" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK g'\breve f8[ g] as4
      \bar "|"
      \exportOK as\breve g8[ f] g4
      \flexBar
      g\breve f4
      \bar "|."
    }
  >>
}