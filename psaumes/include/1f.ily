\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m mi:m la4:m fa\breve sib re4:m re\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "1F" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \stemOff la'\breve sol la4
      \bar "|"
      \stemOff la\breve fa re4
      \bar "||"
      \stemOff la'\breve \flexe sol4
      \bar "|."
    }
  >>
}