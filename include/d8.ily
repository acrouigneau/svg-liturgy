\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m mi:m la4:m fa\breve sib sol4 re\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #2.6 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "D8" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve sol la4
      \bar "|"
      \exportOK la\breve sol mi4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}