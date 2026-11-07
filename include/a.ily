\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve:m s4 d:m es\breve s4 d:m g\breve:m s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "A" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn
      \exportOK bes'\breve c8[ bes] a4
      \bar "|"
      \exportOK g\breve g8[ bes] a4
      \flexBar
      bes\breve g4
      \bar "|."
    }
  >>
}