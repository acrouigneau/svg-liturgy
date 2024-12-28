\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "Q3" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve \stemOn do4
      \bar "|"
      \stemOff fa,\breve sol \stemOn la4
      \bar "|"
      \stemOff sib\breve \stemOn la8 sol4
      \bar "|"
      \stemOff sol\breve fa \stemOn sol4
      \bar "|."
    }
  >>
}