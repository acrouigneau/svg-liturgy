\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sib:9 do4
      do\breve s8 fa4
      fa\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.5 instrumentName = \markup { \box "P6" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve do\breve sol4
      \bar "|"
      \exportOK sol\breve fa8 la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}