\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve mi4:7 la\breve re mi4 la\breve re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.6 instrumentName = \markup { \box "8D-½" }
    }
    \relative
    {
      \global
      \key la \major
      \cadenzaOn
      \exportOK la'\breve si4
      \bar "|"
      \exportOK la\breve fad mi4
      \flexBar
      la\breve fad4
      \bar "|."
    }
  >>
}