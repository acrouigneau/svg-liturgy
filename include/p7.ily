\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve si:m fad4:m fad\breve:m sol re4 s4 re\breve mi si4:m
      s4 la\breve/dod fad/dod re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P7" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \exportOK re'\breve fad\breve la4
      \bar "|"
      \exportOK la\breve si\breve la4
      \bar "|"
      \exportOK la4 fad\breve sold\breve fad4
      \bar "|"
      \exportOK fad4 mi\breve fad\breve re4
      \bar "|."
    }
  >>
}