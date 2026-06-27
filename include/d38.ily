\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sib\breve do:m sol4:m
      sib\breve do:m s4 sib
      sib\breve mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D38" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn \stemUp
      \exportOK sib'\breve do\breve sib4
      \bar "|"
      \exportOK sib\breve sol\breve sib8[ do] sib4
      \flexBar
      sib\breve sol4 \bar "|."
    }
  >>
}