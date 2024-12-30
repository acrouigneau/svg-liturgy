\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  mib\breve s4 sib lab\breve/do s4 mib mib\breve mib4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "I70" }
 }
 \relative
 {
  \global
  \key mib \major
  \cadenzaOn
  \exportOK sib'\breve sol8[ lab] sib4
  \bar "|"
  \exportOK lab\breve sol8[ fa] sol4
  \bar "||"
  sib\breve \flexe sol4
  \bar "|."
 }
 >>
}