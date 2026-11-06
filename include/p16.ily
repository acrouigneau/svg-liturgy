\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi\breve:m s4 mi\breve:m s4 la:m mi\breve:m s la4:m la\breve:m mi:m s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.3 instrumentName = \markup { \box "P16" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK sol'\breve mi4
      \bar "|"
      \exportOK sol\breve mi8[ sol] la4
      \bar "|"
      \exportOK si\breve sol la4
      \bar "|"
      \exportOK la\breve sol mi4
      \bar "|."
    }
  >>
}