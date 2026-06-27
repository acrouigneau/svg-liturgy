\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la\breve:m do re4:m fa\breve sol s8 la4:m
      la\breve:m mi4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "D20" }
    }
    \relative
    {
      \global
      \key do \major
      \cadenzaOn
      \exportOK la'\breve do\breve la4
      \bar "|"
      \exportOK la\breve sol\breve fa8 mi4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}