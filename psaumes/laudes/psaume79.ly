\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 79"
  tagline = ##f
  %copyright = "P19"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOn la'4 sol8 do sib la
    \bar "|"
    la4 r8 fa8 fa fa
    \bar "|"
    sol sol sol la4.
    \bar "|"
    la8 sol fa re4 do8
    \bar "|"
    re2.

    \bar "||"
    \stemOff la'\breve sib \stemOn la4
    \bar "|"
    \stemOff la\breve fa \stemOn sol4
    \bar "|."
  }
  \addlyrics{
      \override LyricText.self-alignment-X = #CENTER
      Dieu, fais nous re -- ve -- nir, que ton vi -- sa -- ge s'é -- claire,
      et nous se -- rons sau -- vés!
    }
}