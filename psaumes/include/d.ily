\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  re\breve s4 do sol\breve s4 re re\breve do4/re
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.4 instrumentName = \markup { \box "D" }
 }
 \relative
 {
  \global
  \key sol \major
  \cadenzaOn
  \exportOK fad'\breve mi8[ fad8] sol4
  \bar "|"
  \exportOK sol\breve la8[ sol] fad4
  \bar "||"
  fad\breve \flexe mi4
  \bar "|."
 }
 >>
}