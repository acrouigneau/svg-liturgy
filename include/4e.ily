\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m mi:m re4:m fa\breve sol la4:m la\breve:m re4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.3 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "4E" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK mi'\breve sol la4
      \bar "|"
      \exportOK la\breve sol mi4
      \flexBar
      \breve re4
      \bar "|."
    }
  >>
}