\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "A" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \stemOff sib'\breve \stemOn do8[ sib] la4
      \bar "|"
      \stemOff sol\breve \stemOn sol8[ sib] la4
      \bar "||"
      \stemOff sib\breve \flexe \stemOn sol4
      \bar "|."
    }
  >>
}