\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m do:m sib4/re
      mib\breve fa sol4:m
      sol\breve:m do4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "D42" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \exportOK sib'\breve do\breve sib4
      \bar "|"
      \exportOK sib\breve la\breve sol4
      \bar "||"
      sib\breve \flexe sol4
      \bar "|."
    }
  >>
}