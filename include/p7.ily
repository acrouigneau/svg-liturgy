\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve b:m fis4:m fis\breve:m g d4 s4 d\breve e b4:m
      s4 a\breve/cis fis/cis d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P7" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \exportOK d'\breve fis\breve a4
      \bar "|"
      \exportOK a\breve b\breve a4
      \bar "|"
      \exportOK a4 fis\breve gis\breve fis4
      \bar "|"
      \exportOK fis4 e\breve fis\breve d4
      \bar "|."
    }
  >>
}