\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve sol:9 mi4:m
      sol\breve do s4
      sol\breve re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "P20" }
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
      si'\breve la4
      \bar "|."
    }
  >>
}