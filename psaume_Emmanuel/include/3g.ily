\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  la\breve:m s4 re4 si\breve:m mi:m la4:m la\breve:m re4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "3G" }
 }
 \relative
 {
  \global
  \key sol \major
  \cadenzaOn
  \exportOK do''\breve si8 [do] la4
  \bar "|"
  \exportOK si\breve sol la4
  \bar "||"
  do\breve \flexe la4
  \bar "|."
 }
 >>
}