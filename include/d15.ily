\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m s mi4:m re\breve:m mi\breve:m s4 la:m la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.2 instrumentName = \markup { \box "D15" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve do\breve si4
      \bar "|"
      \exportOK la\breve sol\breve fa8[ sol] la4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}