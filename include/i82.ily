\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve b4:m d
      a\breve:m c4 g
      g\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "I82" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK g'\breve fis8[ e] d4
      \bar "|"
      \exportOK a'\breve g8[ e] g4
      \flexBar
      g\breve e4
      \bar "|."
    }
  >>
}