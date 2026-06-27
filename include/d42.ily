\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m do:m sib4
      mib\breve fa sol4:m
      sol\breve:m do4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D42" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \exportOK sib'\breve do\breve sib4
      \bar "|"
      \exportOK sib\breve la\breve sol4
      \flexBar
      sib\breve sol4
      \bar "|."
    }
  >>
}