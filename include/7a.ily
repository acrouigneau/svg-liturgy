\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve a4:m g d\breve a:m7 d4 d\breve g4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "7A" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK a'\breve cis8[ a] b4
      \bar "|"
      \exportOK a\breve g fis4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}