\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "D15" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \stemOff la'\breve do\breve \stemOn si4
      \bar "|"
      \stemOff la\breve sol\breve \stemOn fa8[ sol] la4
      \bar "||"
      \stemOff la\breve \flexe \stemOn sol4
      \bar "|."
    }
  >>
}