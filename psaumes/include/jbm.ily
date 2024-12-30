\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve s8 re4:m sol\breve:m sib fa4 fa\breve sol4:m/fa
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "JBM" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sol8 fa4
      \bar "|"
      \exportOK sol\breve re\breve fa4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}