\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve re:m/la sol4:m
      sol\breve:m/sib sib/fa fa4
      fa\breve sol4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "6I" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve fa sol4
      \bar "|"
      \exportOK sol\breve fa fa4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}
