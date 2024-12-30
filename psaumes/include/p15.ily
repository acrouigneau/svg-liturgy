\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve re:m sol4:m sol\breve:m do fa4 fa\breve sol4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P15" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve fa sol4
      \bar "|"
      \exportOK sib\breve sol la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}