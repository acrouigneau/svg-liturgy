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
      \stemOff sol'\breve si la4
      \bar "|"
      \stemOff sol\breve mi re8 mi sol4
      \bar "||"
      \stemOff sol\breve \flexe mi4
      \bar "|."
    }
  >>
}