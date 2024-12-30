\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m s4 fa:m fa\breve:m sol4 do:m do\breve:m fa4:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "B" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve fa8[ sol] lab4
      \bar "|"
      \exportOK lab\breve sol8[ fa] sol4
      \bar "||"
      sol\breve \flexe fa4
      \bar "|."
    }
  >>
}