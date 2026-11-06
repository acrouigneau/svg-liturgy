\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fis\breve:m cis\breve:m d4 b\breve:m/d e4
      cis\breve:m b:m/d e4 cis\breve:m7 cis\breve:m fis4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P17" }
    }
    \relative
    {
      \global
      \key a \major
      \cadenzaOn
      \exportOK fis'\breve gis a4
      \bar "|"
      \exportOK a\breve gis4
      \bar "|"
      \exportOK b\breve a gis4
      \bar "|"
      \exportOK gis\breve a fis4
      \bar "|."
    }
  >>
}