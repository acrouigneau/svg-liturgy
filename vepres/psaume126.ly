\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 126"
  %tagline = ##f
  copyright = "MdP"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    sib'1 la4
    \bar "|"
    sol1 sol4
    \bar "|"
    do1 sib4
    \bar "|"
    la1 sol4 ( sol)
    \bar "|."
  }
}