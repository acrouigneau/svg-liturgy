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
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P20" }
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
      si'\breve \flexe la4
      \bar "|."
    }
  >>
}