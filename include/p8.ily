\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve sol la4 la\breve s re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P8" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \exportOK fad'\breve si la4
      \bar "|"
      \exportOK la\breve mi fad4
      \bar "|."
    }
  >>
}