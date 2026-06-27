\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m s4 re:m mib\breve s4 re:m sol\breve:m s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "A" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \exportOK sib'\breve do8[ sib] la4
      \bar "|"
      \exportOK sol\breve sol8[ sib] la4
      \flexBar
      sib\breve sol4
      \bar "|."
    }
  >>
}