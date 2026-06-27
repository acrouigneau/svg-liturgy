\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve do4 la\breve:m re8 sol4 sol\breve s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.4 \override InstrumentName.Y-offset = #-5.4 instrumentName = \markup { \box "Ps71" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK re'\breve mi4
      \bar "|"
      \exportOK sol\breve fad8 sol4
      \flexBar
      re\breve si4
      \bar "|."
    }
  >>
}