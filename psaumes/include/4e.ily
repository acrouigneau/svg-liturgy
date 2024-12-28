\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "4E" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \stemOff mi'\breve sol \stemOn la4
      \bar "|"
      \stemOff la\breve sol \stemOn mi4
      \bar "||"
      \stemOff mi\breve \flexe \stemOn re4
      \bar "|."
    }
  >>
}