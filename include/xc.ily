\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  re\breve sol s8 fad4:m fad\breve:m sol s8 re4 re\breve s4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "XC" }
 }
 \relative
 {
  \global
  \key re \major
  \cadenzaOn
  \exportOK la'\breve si mi,8 la4
  \bar "|"
  \exportOK la\breve re, mi8 fad4
  \bar "||"
  la\breve \flexe fad4
  \bar "|."
 }
 >>
}