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
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "P21" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve lab\breve sol4
      \bar "|"
      \exportOK sib\breve fa\breve sol4
      \bar "||"
      sol\breve \flexe fa4
      \bar "|."
    }
  >>
}