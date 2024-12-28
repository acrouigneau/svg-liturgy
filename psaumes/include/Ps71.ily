\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff re'\breve mi4
      \bar "|"
      \stemOff sol\breve fad8 sol4
      \bar "||"
      \stemOff re\breve \flexe si4
      \bar "|."
    }
  >>
}