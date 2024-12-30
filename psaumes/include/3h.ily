\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  la\breve:m s mi4:m fa\breve mi:m s4 la:m la\breve:m mi4:m
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #2.5 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "3H" }
 }
 \relative
 {
  \global
  \key do \major
  \cadenzaOn
  \exportOK la'\breve do si4
  \bar "|"
  \exportOK la\breve sol la8[ sol] mi4
  \bar "||"
  la\breve \flexe sol4
  \bar "|."
 }
 >>
}