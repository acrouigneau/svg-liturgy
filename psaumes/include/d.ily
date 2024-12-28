\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "D" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff fad'\breve mi8[ fad8] \stemOn sol4
      \bar "|"
      \stemOff sol\breve la8[ sol] \stemOn  fad4
      \bar "||"
      \stemOff fad\breve \flexe \stemOn mi4
      \bar "|."
    }
  >>
}