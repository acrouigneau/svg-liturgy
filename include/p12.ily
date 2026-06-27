\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m do:m7 fa4
      do\breve:m fa:4 sol4:m sol\breve:m re4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6 instrumentName = \markup { \box "P12" }
    }
    \relative
    {
      \global
      \key sol \minor
      \cadenzaOn
      \exportOK sol'\breve sib\breve la4
      \bar "|"
      \exportOK do\breve sib\breve sol4
      \flexBar
      sol\breve fa4 \bar "|."
    }
  >>
}