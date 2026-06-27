\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m re4:m sol\breve:m s4 mib re\breve:m s4 sol:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "I10" }
    }
    \relative
    {
      \global
      \key sib \major
      \cadenzaOn
      \exportOK sol'\breve fa4
      \bar "|"
      \exportOK sol\breve la8[ sib] sol4
      \bar "|"
      \exportOK fa\breve re8[ fa] sol4
      \bar "|."
    }
  >>
}