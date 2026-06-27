\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve do4 re\breve:m do fa4 sib\breve \parenthesize fa8 do4 do\breve re:m do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "Q3" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve do4
      \bar "|"
      \exportOK fa,\breve sol la4
      \bar "|"
      \exportOK sib\breve la8 sol4
      \bar "|"
      \exportOK sol\breve fa sol4
      \bar "|."
    }
  >>
}