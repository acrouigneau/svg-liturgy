\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m do s4 re:m fa\breve sol s8 la4:m la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "4F" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve sol la8[ si] la4
      \bar "|"
      \exportOK la\breve sol fa8 mi4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}