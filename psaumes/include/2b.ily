\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m do:m/mib mib4 mib\breve re:m s4 sol4 sol\breve:m do4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "2B" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \stemOff sib'\breve do sol4
      \bar "|"
      \stemOff sol\breve fa re8[ fa] sol4
      \bar "||"
      \stemOff sib\breve \flexe sol4
      \bar "|."
    }
  >>
}