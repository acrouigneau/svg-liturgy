\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m sol:m6 s4 re4:m re\breve:m sol:m s8 re4:m
      re\breve:m sol4:m6
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "1B" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sib\breve la8[ sol] la4
      \bar "|"
      \exportOK la\breve sol\breve la8 re,4
      \bar "||"
      la'\breve \flexe sol4
      \bar "|."
    }
  >>
}