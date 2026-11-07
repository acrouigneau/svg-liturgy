\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve s d4 e\breve:m c s4 g g\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "7D" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK g'\breve b a4
      \bar "|"
      \exportOK g\breve e d8[ e] g4
      \flexBar
      g\breve e4
      \bar "|."
    }
  >>
}