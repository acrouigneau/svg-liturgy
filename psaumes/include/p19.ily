\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {

      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "P19" }
    }
    \relative
    {
      \global
      \key fa \major
      \time 6/8
      \stemOn la'4 sol8 do sib la
      \bar "|"
      la4 r8 fa8 fa fa
      \bar "|"
      sol sol sol la4.
      \bar "|"
      la8 sol fa re4 do8
      \bar "|"
      re2.
      \bar "||" \break
      \cadenzaOn
      \override TimeSignature.stencil = ##f
      \stemOff la'\breve sib \stemOn la4
      \bar "|"
      \stemOff la\breve fa \stemOn sol4
      \bar "|."
    }
    \addlyrics{
      \override LyricText.self-alignment-X = #CENTER
      Dieu, fais nous re -- ve -- nir, que ton vi -- sa -- ge s’é -- claire,
      et nous se -- rons sau -- vés!
    }
  >>
  \layout { ragged-last = ##t }
}