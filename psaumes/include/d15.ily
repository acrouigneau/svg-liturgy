\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  la\breve:m s mi4:m re\breve:m mi\breve:m s4 la:m la\breve:m mi4:m
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #1.5 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "D15" }
 }
 \relative
 {
  \global
  \key do \major
  \cadenzaOn
  \exportOK la'\breve do\breve si4
  \bar "|"
  \exportOK la\breve sol\breve fa8[ sol] la4
  \bar "||"
  la\breve \flexe sol4
  \bar "|."
 }
 >>
}