\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "I36" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff si'\breve \stemOn sol8[ si] la4
      \bar "|"
      \stemOff la\breve \stemOn sol8[ fad] sol4
      \bar "||"
      \stemOff si\breve ^\markup{+} \stemOn la4
      \bar "|."
    }
  >>
}