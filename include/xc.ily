\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve sol s8 fad4:m fad\breve:m sol s8 re4 re\breve s4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4.5 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "XC" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \exportOK la'\breve si mi,8 la4
      \bar "|"
      \exportOK la\breve re, mi8 fad4
      \flexBar
      la\breve fad4
      \bar "|."
    }
  >>
}