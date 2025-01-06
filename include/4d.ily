\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve re:m sol4:m
      do\breve sol:m re4:m
      fa\breve sol4:m/fa
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "4D" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve fa\breve sol4
      \bar "|"
      \exportOK sol\breve sib\breve la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}