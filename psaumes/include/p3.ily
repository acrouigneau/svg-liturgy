\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve sol do4 sol\breve si:m re4 re\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "P3" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK la'\breve si\breve sol4
      \bar "|"
      \exportOK sol\breve fad\breve la4
      \bar "||"
      la\breve \flexe sol4
      \bar "|."
    }
  >>
}