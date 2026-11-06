\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      es\breve s4 bes as\breve/c s4 es es\breve es4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "I70" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK bes'\breve g8[ as] bes4
      \bar "|"
      \exportOK as\breve g8[ f] g4
      \flexBar
      bes\breve g4
      \bar "|."
    }
  >>
}