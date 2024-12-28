\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "XC" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \stemOff la'\breve si \stemOn mi,8 la4
      \bar "|"
      \stemOff la\breve re, \stemOn mi8 fad4
      \bar "||"
      \stemOff la\breve ^\markup{+} \stemOn fad4
      \bar "|."
    }
  >>
}