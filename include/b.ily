\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m s4 fa:m fa\breve:m sol4:m do:m do\breve:m fa4:m/do
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "B" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve fa8[ sol] lab4
      \bar "|"
      \exportOK lab\breve sol8[ fa] sol4
      \flexBar
      sol\breve fa4
      \bar "|."
    }
  >>
}