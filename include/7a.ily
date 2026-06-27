\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve la4:m sol re\breve la:m7 re4 re\breve sol4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.8 instrumentName = \markup { \box "7A" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \exportOK la'\breve dod8[ la] si4
      \bar "|"
      \exportOK la\breve sol fad4
      \flexBar
      la\breve sol4
      \bar "|."
    }
  >>
}