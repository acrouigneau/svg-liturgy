\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s e4:m f\breve e:m s4 a:m a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "3H" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve c b4
      \bar "|"
      \exportOK a\breve g a8[ g] e4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}