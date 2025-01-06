\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  sol\breve:m s4 re:m mib\breve s4 re:m sol\breve:m s4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "A" }
 }
 \relative
 {
  \global
  \key sib \major
  \cadenzaOn
  \exportOK sib'\breve do8[ sib] la4
  \bar "|"
  \exportOK sol\breve sol8[ sib] la4
  \bar "||"
  sib\breve \flexe sol4
  \bar "|."
 }
 >>
}