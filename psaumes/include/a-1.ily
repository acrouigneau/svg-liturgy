\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  fa\breve:m s4 do:m reb\breve s4 do fa\breve
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "A(-1t)" }
 }
 \relative
 {
  \global
  \key fa \minor
  \cadenzaOn
  \exportOK lab'\breve sib8[ lab] sol4
  \bar "|"
  \exportOK fa\breve fa8[ lab] sol4
  \bar "||"
  lab\breve \flexe fa4
  \bar "|."
 }
 >>
}
