\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sib4 fa fa\breve s4 do4:7 fa\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "6A" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sib8[ sol] la4
      \bar "|"
      \exportOK la\breve sol8[ fa] sol4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}