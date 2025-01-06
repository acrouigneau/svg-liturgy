\score {
 <<
 \new ChordNames \chords {
  \GlobalChords
  re\breve s fad4:m re\breve sol la4 fad\breve sol la8 re4
 }
 \new Staff \with {
  \remove "Time_signature_engraver"
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "Ps44" }
 }
 \relative
 {
  \global
  \key re \major
  \cadenzaOn
  \exportOK re'\breve fad la4
  \bar "|" \override HorizontalBracketText.text = \markup { \italic "sauf v.17-18" }
  \exportOK la\breve \startGroup si la4 \stopGroup
  \bar "|"
  \exportOK la\breve sol la8 fad4
  \bar "|."
 }
 >>
 \layout {
 \context {
  \Voice \consists "Horizontal_bracket_engraver"
  \override HorizontalBracket.direction = #DOWN
 }
 }
}