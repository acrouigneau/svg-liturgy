\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve do sol4
      mi\breve:m la:m9 re4
      do\breve la:m/do sol4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P2" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK re'\breve mi sol4
      \bar "|"
      \exportOK sol\breve si la4
      \bar "|"
      \exportOK sol\breve mi sol4
      \bar "|."
    }
  >>
}