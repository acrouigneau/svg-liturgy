\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve do8 re4:m re\breve:m do fa4 fa\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "6L" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sol8 fa4
      \bar "|"
      \exportOK fa\breve sol\breve la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}