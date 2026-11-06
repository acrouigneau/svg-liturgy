\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m c s4 d:m f\breve g s8 a4:m a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "4F" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve g a8[ b] a4
      \bar "|"
      \exportOK a\breve g f8 e4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}