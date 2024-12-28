\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "8D-½" }
    }
    \relative
    {
      \global
      \key la \major
      \cadenzaOn
      \stemOff la'\breve \stemOn si4
      \bar "|"
      \stemOff la\breve fad \stemOn mi4
      \bar "||"
      \stemOff la\breve \flexe \stemOn fad4
      \bar "|."
    }
  >>
}