\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve do la4:m do\breve/mi do fa4
      sib\breve re/la sol4:m do\breve/mi do:7 fa4
      re\breve/fa dod:dim/mi re4:m do\breve/mi do:7 fa4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P18" }
    }
    \relative
    {
      \global
      \key fa \major
      \cadenzaOn  \override HorizontalBracketText.text = \markup { \italic "sauf pour doxologie" }
      \exportOK la'\breve sol\breve fa4
      \bar "|"
      \exportOK do'\breve sib\breve la4
      \bar "|"
      \exportOK re\breve
      \startGroup
      \exportOK do\breve sib4
      \bar "|"
      \exportOK do\breve sib\breve la4
      \stopGroup
      \bar "|" \break
      \exportOK re,\breve mi\breve fa4
      \bar "|"
      \exportOK do'\breve  sib\breve la4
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
