\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve si4:m re
      la\breve:m do4 sol
      sol\breve do4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #2.5 instrumentName = \markup { \box "I82" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK sol'\breve fad8[ mi] re4
      \bar "|"
      \exportOK la'\breve sol8[ mi] sol4
      \bar "||"
      \exportOK sol\breve \flexe mi4
      \bar "|."
    }
  >>
}