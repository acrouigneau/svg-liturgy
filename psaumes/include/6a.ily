\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "6A" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve sib8[ sol] la4
      \bar "|"
      \stemOff la\breve sol8[ fa] sol4
      \bar "||"
      \stemOff sol\breve \flexe mi4
      \bar "|."
    }
  >>
}