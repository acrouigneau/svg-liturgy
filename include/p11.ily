\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      si\breve:m re mi4:m sol\breve la s8 si4:m si\breve:m fad4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P11" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \exportOK si'\breve la\breve si4
      \bar "|"
      \exportOK si\breve la\breve sol8 fad4
      \flexBar
      si\breve la4
      \bar "|."
    }
  >>
}