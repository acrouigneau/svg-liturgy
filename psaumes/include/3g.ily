\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "3G" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff do''\breve si8 [do] la4
      \bar "|"
      \stemOff si\breve sol la4
      \bar "||"
      \stemOff do\breve \flexe la4
      \bar "|."
    }
  >>
}