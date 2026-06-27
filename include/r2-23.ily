\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m sib \parenthesize fa8 do4 re\breve:m sol:m s8 re4:m re\breve:m do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "R2-23" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sib la8 sol4
      \bar "|"
      \exportOK fa\breve sol la8 re,4
      \flexBar
      la'\breve sol4
      \bar "|."
    }
  >>
}