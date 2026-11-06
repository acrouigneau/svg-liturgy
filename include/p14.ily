\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      es\breve bes g4:m
      es\breve bes s8 bes4
      es\breve c:m7 g4:m
      es\breve bes es4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P14" }
    }
    \relative
    {
      \global
      \key es \major
      \cadenzaOn
      \exportOK g'\breve _\markup{ \italic "v1: prendre stiques 1 et 4" } bes g4
      \bar "|"
      \exportOK g\breve f es8 f4
      \bar "|"
      \exportOK bes\breve c bes4
      \bar "|"
      \exportOK g\breve f es4
      \bar "|."
    }
  >>
}