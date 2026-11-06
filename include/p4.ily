\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve mi:m si4:m sol\breve re mi4:m mi\breve:m si:m do4 do\breve s re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P4" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK re'\breve sol si4
      \bar "|"
      \exportOK si\breve la sol4
      \bar "|"
      \exportOK sol\breve fad\breve mi4
      \bar "|"
      \exportOK mi\breve sol la4
      \bar "|."
    }
  >>
}