\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e\breve:m a:m6+ b4:m b\breve:m e:m s4 e\breve:m a4:m6+
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6 instrumentName = \markup { \box "P13" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK b'\breve a\breve b4
      \bar "|"
      \exportOK b\breve g\breve e4
      \flexBar
      \exportOK b'\breve a4
      \bar "|."
    }
  >>
}