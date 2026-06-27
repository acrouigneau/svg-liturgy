\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve s4 re:7 la\breve:m s4 sol sol\breve re4:7
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "I36" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK si'\breve sol8[ si] la4
      \bar "|"
      \exportOK la\breve sol8[ fad] sol4
      \flexBar
      si\breve la4
      \bar "|."
    }
  >>
}