
\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mib\breve fa:m sol4:m do\breve:m fa:m mib4 mib\breve mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "D29" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sib'\breve do\breve sol4
      \bar "|"
      \exportOK sol\breve fa\breve sol4
      \flexBar
      sib\breve sol4
      \bar "|."
    }
  >>
}