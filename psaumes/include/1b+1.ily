\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      \transpose fa sol {
        re\breve:m sol:m6 s4 re4:m re\breve:m sol:m s8 re4:m
        re\breve:m sol4:m6
      }
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #2 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "1B+1" }
    }
    {
      \global
      \transpose fa sol
      \relative {
        \key fa \major
        \cadenzaOn
        \exportOK la'\breve sib\breve la8[ sol] la4
        \bar "|"
        \exportOK la\breve sol\breve la8 re,4
        \bar "||"
        la'\breve \flexe sol4
        \bar "|."
      }
    }
  >>
}