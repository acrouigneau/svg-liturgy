\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      bes\breve f4:7 bes\breve ees f4 bes\breve ees4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.6 instrumentName = \markup { \box "8D" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn
      \exportOK bes'\breve c4
      \bar "|"
      \exportOK bes\breve g f4
      \flexBar
      bes\breve g4
      \bar "|."
    }
  >>
}