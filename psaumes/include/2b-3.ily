\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "2B-1.5" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff sol'\breve sol la8 sol4
      \bar "|"
      \stemOff sol\breve sol fad8[ re] mi4
      \bar "||"
      \stemOff sol\breve \flexe mi4
      \bar "|."
    }
  >>
}