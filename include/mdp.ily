\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      do\breve:7 fa4
      sol\breve:7 do4
      do\breve fa4:4
      fa\breve/do \parenthesize do8:4 do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \tiny \box "MdP" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK sib'\breve la4
      \bar "|"
      \exportOK sol\breve sol4
      \bar "|"
      \exportOK do\breve sib4
      \bar "|"
      \exportOK la\breve sol8 sol4
      \bar "|."
    }
  >>
}