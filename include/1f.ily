\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m mi:m la4:m fa\breve sib re4:m re\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "1F" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sol la4
      \bar "|"
      \exportOK la\breve fa re4
      \flexBar
      la'\breve sol4
      \bar "|."
    }
  >>
}