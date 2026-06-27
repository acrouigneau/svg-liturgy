\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi\breve:m si4:m re\breve la:m7 mi4:m mi\breve:m
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-5.5 instrumentName = \markup { \box "P23" }
    }
    \relative
    {
      \global
      \key sol \major
      \cadenzaOn
      \exportOK sol'\breve fad4
      \bar "|"
      \exportOK la\breve sol\breve mi4
      \flexBar
      sol\breve mi4
      \bar "|."
    }
  >>
}