\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve:m e:m a4:m f\breve bes d4:m d\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "1F" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve g a4
      \bar "|"
      \exportOK a\breve f d4
      \flexBar
      a'\breve g4
      \bar "|."
    }
  >>
}