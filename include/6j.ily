\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve la:m re4:m
      re\breve:m sol:m s4 fa
      fa\breve do
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "6J" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn
      \exportOK la'\breve do\breve la4
      \bar "|"
      la\breve sol fa8[ sol] la4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}