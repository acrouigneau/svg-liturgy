\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "3H" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \stemOff la'\breve do si4
      \bar "|"
      \stemOff la\breve sol la8[ sol] mi4
      \bar "||"
      \stemOff la\breve \flexe  sol4
      \bar "|."
    }
  >>
}