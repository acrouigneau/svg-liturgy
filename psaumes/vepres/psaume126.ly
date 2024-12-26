\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 126"
  tagline = ##f
  %copyright = "MdP"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    sib'\breve la4
    \bar "|"
    sol\breve sol4
    \bar "|"
    do\breve sib4
    \bar "|"
    la\breve sol4 ( sol)
    \bar "|."
  }
}