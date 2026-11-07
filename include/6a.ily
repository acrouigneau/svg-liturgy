\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve bes4 f f\breve s4 c4:7 f\breve c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6A" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK a'\breve bes8[ g] a4
      \bar "|"
      \exportOK a\breve g8[ f] g4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}