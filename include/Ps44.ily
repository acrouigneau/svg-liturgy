\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve s fis4:m d\breve g a4 fis\breve g s8 d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3.7 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "Ps44" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \exportOK d'\breve fis a4
      \bar "|" \override HorizontalBracketText.text = \markup { \italic "sauf v.17-18" }
      \exportOK a\breve \startGroup b a4 \stopGroup
      \bar "|"
      \exportOK a\breve g a8 fis4
      \bar "|."
    }
  >>
  \layout {
    \context {
      \Voice \consists "Horizontal_bracket_engraver"
      \override HorizontalBracket.direction = #DOWN
    }
  }
}