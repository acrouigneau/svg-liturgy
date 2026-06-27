\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fad\breve:m dod\breve:m6 re4 si\breve:m/re mi4
      dod\breve:m7 si:m/re mi4 dod\breve:m7 dod\breve:m6 fad4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P17" }
    }
    \relative
    {
      \global
      \key la \major
      \cadenzaOn
      \exportOK fad'\breve sold la4
      \bar "|"
      \exportOK la\breve sold4
      \bar "|"
      \exportOK si\breve la sold4
      \bar "|"
      \exportOK sold\breve la fad4
      \bar "|."
    }
  >>
}