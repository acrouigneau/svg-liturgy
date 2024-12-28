\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "R2-23" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve sib la8 sol4
      \bar "|"
      \stemOff fa\breve sol la8 re,4
      \bar "||"
      \stemOff la'\breve \flexe sol4
      \bar "|."
    }
  >>
}