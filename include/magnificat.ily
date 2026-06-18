\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve s4 bes\breve f4 f\breve c:7 f4 f\breve c4:7
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \tiny \box "Magn." }
    }
    \relative
    {
      \global
      \key d \minor
      \cadenzaOn
      \exportOK f'8[ g] a\breve bes a4
      \bar "|"
      \exportOK a\breve g f4
      \bar "||"
      a\breve\flexe g4
      \bar "|."
    }
  >>
}