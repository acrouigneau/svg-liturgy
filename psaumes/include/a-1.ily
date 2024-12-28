\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "A(-1t)" }
    }
    \relative
    {
      \global
      \key fa \minor
      \cadenzaOn
      \stemOff lab'\breve \stemOn sib8[ lab] sol4
      \bar "|"
      \stemOff fa\breve \stemOn fa8[ lab] sol4
      \bar "||"
      \stemOff lab\breve ^\markup{+} \stemOn fa4
      \bar "|."
    }
  >>
}
