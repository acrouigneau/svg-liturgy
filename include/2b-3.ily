\score {
 <<
 \new ChordNames \chords {
  \GlobalChords

 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "2B-1.5" }
 }
 \relative
 {
  \global
  \key g \major
  \cadenzaOn
  \exportOK g'\breve g a8 g4
  \bar "|"
  \exportOK g\breve g fis8[ d] e4
  \bar "||"
  g\breve \flexe e4
  \bar "|."
 }
 >>
}