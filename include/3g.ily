\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m s4 re4 si\breve:m mi:m la4:m la\breve:m re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "3G" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK do''\breve si8 [do] la4
      \bar "|"
      \exportOK si\breve sol la4
      \flexBar
      do\breve la4
      \bar "|."
    }
  >>
}