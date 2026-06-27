\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m re8:m do4
      do\breve s8 fa4
      do\breve la:m/do s8 re4:m
      sib\breve s8 do4

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P5" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK sib'\breve la8 sol4
      \bar "|"
      \exportOK sol\breve fa8 la4
      \bar "|"
      \exportOK sol\breve la\breve sol8 fa4
      \bar "|"
      \exportOK fa\breve mi8 sol4
      \bar "|."
    }
  >>
}