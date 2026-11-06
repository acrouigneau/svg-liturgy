\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve e:m b4:m g\breve d e4:m e\breve:m b:m c4 c\breve s d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P4" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK d'\breve g b4
      \bar "|"
      \exportOK b\breve a g4
      \bar "|"
      \exportOK g\breve fis\breve e4
      \bar "|"
      \exportOK e\breve g a4
      \bar "|."
    }
  >>
}