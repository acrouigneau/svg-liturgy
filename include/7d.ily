\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve s re4 mi\breve:m do s4 sol sol\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "7D" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK sol'\breve si la4
      \bar "|"
      \exportOK sol\breve mi re8[ mi] sol4
      \flexBar
      sol\breve mi4
      \bar "|."
    }
  >>
}