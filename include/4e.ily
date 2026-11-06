\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m e:m d4:m f\breve g a4:m a\breve:m d4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.3 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "4E" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK e'\breve g a4
      \bar "|"
      \exportOK a\breve g e4
      \flexBar
      \breve d4
      \bar "|."
    }
  >>
}