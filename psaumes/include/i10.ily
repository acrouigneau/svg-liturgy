\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "I10" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \stemOff sol'\breve \stemOn fa4
      \bar "|"
      \stemOff sol\breve \stemOn la8[ sib] sol4
      \bar "|"
      \stemOff fa\breve \stemOn re8[ fa] sol4
      \bar "|."
    }
  >>
}