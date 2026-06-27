\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve do fa4 fa\breve re:m/la sol4:m sol\breve:m re sol4:m sol\breve:m do fa4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "Q2" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sol la4
      \bar "|"
      \exportOK la\breve fa sol4
      \bar "|"
      \exportOK sib\breve la sib4
      \bar "|"
      \exportOK sib\breve sol la4
      \bar "|."
    }
  >>
}