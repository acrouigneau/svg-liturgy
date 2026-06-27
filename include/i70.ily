\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mib\breve s4 sib lab\breve/do s4 mib mib\breve mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "I70" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sib'\breve sol8[ lab] sib4
      \bar "|"
      \exportOK lab\breve sol8[ fa] sol4
      \flexBar
      sib\breve sol4
      \bar "|."
    }
  >>
}