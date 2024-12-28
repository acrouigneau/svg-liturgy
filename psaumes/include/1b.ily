\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "1B" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve sib\breve \stemOn sol8 la4
      \bar "|"
      \stemOff la\breve sol\breve \stemOn fa8 re4
      \bar "||"
      \stemOff la'\breve \flexe sol4
      \bar "|."
    }
  >>
}