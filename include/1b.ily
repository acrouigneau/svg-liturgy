\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve:m g:m6 s4 d4:m d\breve:m g:m s8 d4:m
      d\breve:m g4:m6
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "1B" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve bes\breve a8[ g] a4
      \bar "|"
      \exportOK a\breve g\breve a8 d,4
      \bar "||"
      a'\breve \flexe g4
      \bar "|."
    }
  >>
}