\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve c a4:m c\breve/e c f4
      bes\breve d/a g4:m c\breve/e c:7 f4
      d\breve/f cis:dim/e d4:m c\breve/e c:7 f4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P18" }
    }
    \relative
    {
      \global
      \key f \major
      \cadenzaOn  \override HorizontalBracketText.text = \markup { \italic "sauf pour doxologie" }
      \exportOK a'\breve g\breve f4
      \bar "|"
      \exportOK c'\breve bes\breve a4
      \bar "|"
      \exportOK d\breve
      \startGroup
      \exportOK c\breve bes4
      \bar "|"
      \exportOK c\breve bes\breve a4
      \stopGroup
      \bar "|" \break
      \exportOK d,\breve e\breve f4
      \bar "|"
      \exportOK c'\breve  bes\breve a4
      \bar "|."
    }

  >>
  \layout {
    \context {
      \Voice \consists "Horizontal_bracket_engraver"
      \override HorizontalBracket.direction = #DOWN
    }
    ragged-last = ##t
    ragged-right = ##t
  }
}
