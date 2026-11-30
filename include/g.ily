\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  g\breve:m d:m es4 c\breve:m f:4 s8 g4 g\breve:m g4:4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3.5 \override InstrumentName.Y-offset = #-6.3 instrumentName = \markup { \box "G" }
 }
 {
  \new Voice \relative
  {
  \global
  \key bes \major
  \cadenzaOn
  \exportOK d'\breve f g4
  \bar "|"
  \exportOK c\breve bes\breve a8 g4
  \bar "||"
  d\breve \flexe c4
  \bar "|."
  }
 }
 >>
}