\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      es\breve bes g4:m as\breve bes es4 es\breve bes4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "PH" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK g'\breve bes\breve g4
      \bar "|"
      \exportOK as\breve f\breve g4
      \flexBar
      g\breve f4
      \bar "|."
    }
  >>
}