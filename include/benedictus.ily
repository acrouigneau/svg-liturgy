\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      s4 g\breve/b s8 c4 e\breve:m b:m/fis s4 d g\breve/b c4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.2 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "Ben." }
    }
    \relative
    {
      \global
      \key g \major
      \cadenzaOn
      \exportOK d'8[ e] g\breve a8 g4  \bar "||"
      \bar "|"
      \exportOK  g\breve fis g8[ e] d4
      \flexBar
      g\breve e4
      \bar "|."
    }
  >>
}