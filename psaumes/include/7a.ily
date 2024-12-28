\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "7A" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \stemOff la'\breve \stemOn dod8[ la] si4
      \bar "|"
      \stemOff la\breve sol \stemOn fad4
      \bar "||"
      \stemOff la\breve \flexe \stemOn sol4
      \bar "|."
    }
  >>
}