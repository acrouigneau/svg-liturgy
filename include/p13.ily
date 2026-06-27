\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi\breve:m la:m6+ si4:m si\breve:m mi:m s4 mi\breve:m la4:m6+
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6 instrumentName = \markup { \box "P13" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK si'\breve la\breve si4
      \bar "|"
      \exportOK si\breve sol\breve mi4
      \flexBar
      \exportOK si'\breve la4
      \bar "|."
    }
  >>
}