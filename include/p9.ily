\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sib:7 do4
      sol\breve:m do/sol fa4
      fa\breve sib la4:m
      fa\breve do fa4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P9" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK fa'\breve la\breve sol4
      \bar "|"
      \exportOK sol\breve sib\breve la4
      \bar "|"
      \exportOK la\breve re\breve do4
      \bar "|"
      \exportOK la\breve sol\breve fa4
      \bar "|."
    }
  >>
}