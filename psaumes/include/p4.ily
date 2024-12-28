\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve s s4 sol\breve re mi4:m mi\breve:m si:m do4 do\breve s re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup {  \box "P4" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \stemOff re'\breve sol si4
      \bar "|"
      \stemOff si\breve la sol4
      \bar "|"
      \stemOff sol\breve fad\breve  mi4
      \bar "|"
      \stemOff mi\breve sol la4
      \bar "|."
    }
  >>
}