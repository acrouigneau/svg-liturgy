\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e\breve:m s4 e\breve:m s4 a:m e\breve:m s a4:m a\breve:m e:m s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "P16" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK g'\breve e4
      \bar "|"
      \exportOK g\breve e8[ g] a4
      \bar "|"
      \exportOK b\breve g a4
      \bar "|"
      \exportOK a\breve g e4
      \bar "|."
    }
  >>
}