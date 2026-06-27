\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m s mi4:m
      fa\breve mi:m la4:m
      la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "3Hs" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve do\breve si4
      \bar "|"
      \exportOK la\breve sol\breve mi4
      \flexBar
      la\breve sol4 \bar "|."
    }
  >>
}