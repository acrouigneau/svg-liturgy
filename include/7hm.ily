\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  mi\breve:m s4 re re\breve s4 mi:m mi\breve:m re4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #2.8 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "7Hm" }
 }
 \relative
 {
  \global
  \key sol \major
  \cadenzaOn
  \exportOK si'\breve la8[ sol] fad4
  \bar "|"
  \exportOK la\breve fad8[ sol] mi4
  \bar "||"
  si'\breve \flexe la4
  \bar "|."
 }
 >>
}