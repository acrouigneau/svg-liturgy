\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "I70" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \stemOff sib'\breve sol8[ lab] sib4
      \bar "|"
      \stemOff lab\breve sol8[ fa] sol4
      \bar "||"
      \stemOff sib\breve \flexe \stemOn sol4
      \bar "|."
    }
  >>
}