\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sib\breve do:m/mib sol4:m
      sib\breve do:m/mib s4 sib
      sib\breve mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "D38" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn \stemUp
      \exportOK sib'\breve do\breve sib4
      \bar "|"
      \exportOK sib\breve sol\breve sib8[ do] sib4 \bar "||"
      sib\breve \flexe sol4 \bar "|."
    }
  >>
}