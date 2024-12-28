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
      \key re \major
      \cadenzaOn
      \stemOff re'\breve fad la4
      \bar "|"
      \stemOff la\breve si la4
      \bar "|"
      \stemOff la\breve sol la8 fad4
      \bar "|."
    }
  >>
}