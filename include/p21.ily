\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m fa:m do4:m
      mib\breve re:m sol4:m
      sol\breve:m re4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P21" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve lab\breve sol4
      \bar "|"
      \exportOK sib\breve fa\breve sol4
      \flexBar
      sol\breve fa4
      \bar "|."
    }
  >>
}