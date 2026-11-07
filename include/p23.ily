\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e\breve:m b4:m d\breve a:m7 e4:m e\breve:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P23" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK g'\breve fis4
      \bar "|"
      \exportOK a\breve g\breve e4
      \flexBar
      g\breve e4
      \bar "|."
    }
  >>
}