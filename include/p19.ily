\score {
  <<

    \relative
    {
      \global
      \key fa \major
      \time 6/8
      la'4 sol8 do sib la
      \bar "|"
      la4 r8 fa8 fa fa
      \bar "|"
      sol sol sol la4.
      \bar "|"
      la8 sol fa re4 do8
      \bar "|"
      re2.
      \bar "||"
    }
    \addlyrics{
      \GlobalLyrics
      Dieu, fais nous re -- ve -- nir, que ton vi -- sa -- ge s’é -- claire,
      et nous se -- rons sau -- vés!
    }
  >>
  \layout { ragged-last = ##t }
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      fa\breve sib fa4 fa\breve s do4:7
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P19" }
    }
    \relative
    {
      \key fa \major
      \cadenzaOn
      \override TimeSignature.stencil = ##f
      \exportOK la'\breve sib la4
      \bar "|"
      \exportOK la\breve fa sol4
      \bar "|."
    }
  >>
  \layout { ragged-last = ##t }
}