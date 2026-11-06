\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve a:m d4:m
      d\breve:m g:m s4 f
      f\breve c
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "6J" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve c\breve a4
      \bar "|"
      a\breve g f8[ g] a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}