\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  mib\breve sib/mib mib4 lab\breve/mib sib/mib mib4 mib\breve sib4/mib
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "PH" }
 }
 \relative
 {
  \global
  \key mib \major
  \cadenzaOn
  \exportOK sol'\breve sib\breve sol4
  \bar "|"
  \exportOK lab\breve fa\breve sol4
  \bar "||"
  sol\breve \flexe fa4
  \bar "|."
 }
 >>
}