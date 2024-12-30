\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sib4 do sol\breve:m sib4/do fa fa\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "P1" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sib8[ la] sol4
      \bar "|"
      \exportOK sol\breve fa8[ re] fa4
      \bar "||"
      \exportOK la\breve \flexe sol4
      \bar "|."
    }
  >>
}