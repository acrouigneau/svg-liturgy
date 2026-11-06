\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve:m s e4:m d\breve:m e\breve:m s4 a:m a\breve:m e4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "D15" }
    }
    \relative
    {
      \global
      \key c \major
      \cadenzaOn
      \exportOK a'\breve c\breve b4
      \bar "|"
      \exportOK a\breve g\breve f8[ g] a4
      \flexBar
      a\breve g4
      \bar "|."
    }
  >>
}