\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve s fad4:m la\breve s mi4 fad\breve:m re la4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "T1" }
    }
    \relative
    {
      \global
      \key la \major
      \cadenzaOn
      \exportOK mi'\breve fad la4
      \bar "|"
      \exportOK la\breve dod si4
      \bar "|"
      \exportOK la\breve fad la4
      \bar "|."
    }
  >>
}