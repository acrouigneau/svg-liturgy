\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  re\breve s fad4:m re\breve sol:4 la4:7 fad\breve:m sol \parenthesize la8 re4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "T1" }
 }
 \relative
 {
  \global
  \key re \major
  \cadenzaOn
  \exportOK re'\breve fad la4
  \bar "|"
  \exportOK la\breve dod si4
  \bar "|"
  \exportOK la\breve sol la8 fad4
  \bar "|."
 }
 >>
}