\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  mi\breve:m si4:m/re si\breve:m s mi4:m mi\breve:m si4:m
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P23" }
 }
 \relative
 {
  \global
  \key sol \major
  \cadenzaOn
  \exportOK sol'\breve fad4
  \bar "|"
  \exportOK la\breve sol\breve mi4
  \bar "||"
  sol\breve \flexe mi4
  \bar "|."
 }
 >>
}