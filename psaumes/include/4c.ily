\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "4C" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \stemOff la'\breve sol8[ la] si4
      \bar "|"
      \stemOff la\breve si8[ sol] mi4
      \bar "||"
      \stemOff la\breve \flexe sol4
      \bar "|."
    }
  >>
}