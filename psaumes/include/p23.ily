\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "P23" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff sol'\breve \stemOn fad4
      \bar "|"
      \stemOff la\breve sol\breve \stemOn mi4
      \bar "||"
      \stemOff sol\breve \flexe \stemOn mi4
      \bar "|."
    }
  >>
}