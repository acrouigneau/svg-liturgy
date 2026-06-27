\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve s4. mi4:m si\breve:m do4 re sol\breve re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "F" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK si'\breve la8[ si do] si4
      \bar "|"
      \exportOK si\breve sol8[ mi] la4
      \flexBar
      si\breve la4
      \bar "|."
    }
  >>
}