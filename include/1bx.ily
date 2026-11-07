\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve:m g:m6 s8 d4:m d\breve:m g:m s8 d4:m
      d\breve:m g4:m6
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "1B" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve bes\breve g8 a4
      \bar "|"
      \exportOK a\breve g\breve f8 d4
      \flexBar
      a'\breve g4
      \bar "|."
    }
  >>
}