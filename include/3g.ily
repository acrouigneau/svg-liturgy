\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s4 d4 b\breve:m e:m a4:m a\breve:m d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "3G" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK c''\breve b8 [c] a4
      \bar "|"
      \exportOK b\breve g a4
      \flexBar
      c\breve a4
      \bar "|."
    }
  >>
}