\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "B" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \stemOff sol'\breve \stemOn fa8[ sol] lab4
      \bar "|"
      \stemOff lab\breve \stemOn sol8[ fa] sol4
      \bar "||"
      \stemOff sol\breve \flexe \stemOn fa4
      \bar "|."
    }
  >>
}