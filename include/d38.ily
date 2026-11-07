\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      bes\breve c:m g4:m
      bes\breve c:m s4 bes
      bes\breve es4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D38" }
    }
    \relative
    {
      \global
      \key bes \major
      \cadenzaOn \stemUp
      \exportOK bes'\breve c\breve bes4
      \bar "|"
      \exportOK bes\breve g\breve bes8[ c] bes4
      \flexBar
      bes\breve g4 \bar "|."
    }
  >>
}