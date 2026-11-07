\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve c g4
      e\breve:m a:m d4
      c\breve a:m/c g4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.7 instrumentName = \markup { \box "P2" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK d'\breve e g4
      \bar "|"
      \exportOK g\breve b a4
      \bar "|"
      \exportOK g\breve e g4
      \bar "|."
    }
  >>
}