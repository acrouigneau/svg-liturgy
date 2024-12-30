\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi\breve:m la:m6+/mi si4:m/re si\breve:m/re mi:m s4 mi\breve:m la4:m6+/mi
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "P13" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK si'\breve la\breve si4
      \bar "|"
      \exportOK si\breve sol\breve mi4
      \bar "||"
      \exportOK si'\breve \flexe la4
      \bar "|."
    }
  >>
}