\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      c\breve:7 f4
      g\breve:7 c4
      c\breve f4:4
      f\breve s8 c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \tiny \box "MdP" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn
      \exportOK bes'\breve a4
      \bar "|"
      \exportOK g\breve g4
      \bar "|"
      \exportOK c\breve bes4
      \bar "|"
      \exportOK a\breve g8 g4
      \bar "|."
    }
  >>
}