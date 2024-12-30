\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sol:m s4 fa
      la\breve:m re:m do8 sol4:m
      fa\breve sol4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P10" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK fa'\breve sol\breve la8[ sib] la4
      \bar "|"
      \exportOK la\breve fa\breve mi8 re4
      \bar "||"
      fa\breve \flexe re4 \bar "|."
    }
  >>
}