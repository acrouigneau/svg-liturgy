\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      a\breve s fis4:m a\breve s e4 fis\breve:m d a4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.2 \override InstrumentName.Y-offset = #-6.3 instrumentName = \markup { \box "T1" }
    }
    \relative
    {
      \global
      \key a \major
      \cadenzaOn
      \exportOK e'\breve fis a4
      \bar "|"
      \exportOK a\breve cis b4
      \bar "|"
      \exportOK a\breve fis a4
      \bar "|."
    }
  >>
}