
\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "D29" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \stemOff sib'\breve do\breve \stemOn sol4
      \bar "|"
      \stemOff sol\breve fa\breve \stemOn sol4
      \bar "||"
      \stemOff sib\breve ^\markup{+} \stemOn sol4
      \bar "|."
    }
  >>
}