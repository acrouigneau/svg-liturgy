\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve bes4 c g\breve:m bes4/c f f\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P1" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve bes8[ a] g4
      \bar "|"
      \exportOK g\breve f8[ d] f4
      \flexBar
      \exportOK a\breve g4
      \bar "|."
    }
  >>
}