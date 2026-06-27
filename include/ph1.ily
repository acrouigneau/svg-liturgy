\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mib\breve sib sol4:m lab\breve sib mib4 mib\breve sib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "PH" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve sib\breve sol4
      \bar "|"
      \exportOK lab\breve fa\breve sol4
      \flexBar
      sol\breve fa4
      \bar "|."
    }
  >>
}