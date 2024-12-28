\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "PH" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \stemOff sol'\breve sib\breve \stemOn sol4
      \bar "|"
      \stemOff lab\breve fa\breve \stemOn sol4
      \bar "||"
      \stemOff sol\breve \flexe \stemOn fa4
      \bar "|."
    }
  >>
}