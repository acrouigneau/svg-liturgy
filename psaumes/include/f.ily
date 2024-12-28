\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "F" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff si'\breve la8[ si do] si4
      \bar "|"
      \stemOff si\breve sol8[ mi] la4
      \bar "||"
      \stemOff si\breve \flexe la4
      \bar "|."
    }
  >>
}