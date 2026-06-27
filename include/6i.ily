\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve re:m sol4:m
      sol\breve:m sib fa4
      fa\breve sol4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6I" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve fa sol4
      \bar "|"
      \exportOK sol\breve fa fa4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}
