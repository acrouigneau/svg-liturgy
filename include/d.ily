\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve s4 c g\breve s4 d d\breve c4/d
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "D" }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK fis'\breve e8[ fis8] g4
      \bar "|"
      \exportOK g\breve a8[ g] fis4
      \flexBar
      fis\breve e4
      \bar "|."
    }
  >>
}