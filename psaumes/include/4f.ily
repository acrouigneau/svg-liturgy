\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  la\breve:m do s4 re:m fa\breve sol s8 la4:m la\breve:m mi4:m
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #2.5 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "4F" }
 }
 \relative
 {
  \global
  \key do \major
  \cadenzaOn
  \exportOK la'\breve sol la8[ si] la4
  \bar "|"
  \exportOK la\breve sol fa8 mi4
  \bar "||"
  la\breve \flexe sol4
  \bar "|."
 }
 >>
}