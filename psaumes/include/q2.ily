\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "Q2" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve  sol \stemOn la4
      \bar "|"
      \stemOff la\breve fa \stemOn sol4
      \bar "|"
      \stemOff sib\breve la \stemOn sib4
      \bar "|"
      \stemOff sib\breve sol \stemOn la4
      \bar "|."
    }
  >>
}