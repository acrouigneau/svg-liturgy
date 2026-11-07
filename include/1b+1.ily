\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      \transpose f g {
        d\breve:m g:m6 s4 d4:m d\breve:m g:m s8 d4:m
        d\breve:m g4:m6
      }
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.6 instrumentName = \markup { \box "1B+1" }
    }
    {
      \global
      \transpose f g
      \relative {
        \key f \major
        \cadenzaOn
        \exportOK a'\breve bes\breve a8[ g] a4
        \bar "|"
        \exportOK a\breve g\breve a8 d,4
        \flexBar
        a'\breve g4
        \bar "|."
      }
    }
  >>
}