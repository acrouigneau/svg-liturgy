\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m s4 mi:m7 la\breve:m sol4 la:m la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.7 instrumentName = \markup { \box "4C" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve sol8[ la] si4
      \bar "|"
      \exportOK la\breve si8[ sol] mi4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}