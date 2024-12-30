\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m mi4:m/la
      la\breve:m sol4
      la\breve:m s8 re4:m/la
      re\breve:m7 s8 la4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #1.5 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box \tiny "PH2" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve sol4
      \bar "|"
      \exportOK la\breve si4
      \bar "|"
      \exportOK la\breve sol8 fa4
      \bar "|"
      \exportOK la\breve sol8 mi4
      \bar "|."
    }
  >>
}