\score {
 <<
 \new ChordNames \chords {
  \GlobalChords

 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "1B" }
 }
 \relative
 {
  \global
  \key fa \major
  \cadenzaOn
  \exportOK la'\breve sib\breve sol8 la4
  \bar "|"
  \exportOK la\breve sol\breve fa8 re4
  \bar "||"
  la'\breve \flexe sol4
  \bar "|."
 }
 >>
}