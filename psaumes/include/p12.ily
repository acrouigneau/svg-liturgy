\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m do:m7/mib fa4
      do\breve:m/mib fa:4 sol4:m sol\breve:m re4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "P12" }
    }
    \relative
    {
      \global
      \key sol \minor
      \cadenzaOn
      \exportOK sol'\breve sib\breve la4
      \bar "|"
      \exportOK do\breve sib\breve sol4 \bar "||"
      sol\breve \flexe fa4 \bar "|."
    }
  >>
}