\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m c:m bes4
      es\breve f g4:m
      g\breve:m c4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D42" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn
      \exportOK bes'\breve c\breve bes4
      \bar "|"
      \exportOK bes\breve a\breve g4
      \flexBar
      bes\breve g4
      \bar "|."
    }
  >>
}