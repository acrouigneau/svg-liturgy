\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "6G" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve sol8 fa4
      \bar "|"
      \stemOff sol\breve re fa4
      \bar "||"
      \stemOff la\breve \flexe sol4
      \bar "|."
    }
  >>
}