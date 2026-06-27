\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve s8 re4:m sol\breve:m sib fa4 fa\breve sol4:m/fa
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6G" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sol8 fa4
      \bar "|"
      \exportOK sol\breve re fa4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}