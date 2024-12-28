\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "7Hm" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff si'\breve \stemOn la8[ sol] fad4
      \bar "|"
      \stemOff la\breve \stemOn fad8[ sol] mi4
      \bar "||"
      \stemOff si'\breve \flexe \stemOn la4
      \bar "|."
    }
  >>
}