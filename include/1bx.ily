\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve:m sol:m6 s8 re4:m re\breve:m sol:m s8 re4:m
      re\breve:m sol4:m6
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "1B" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve sib\breve sol8 la4
      \bar "|"
      \exportOK la\breve sol\breve fa8 re4
      \flexBar
      la'\breve sol4
      \bar "|."
    }
  >>
}