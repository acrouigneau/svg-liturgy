\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 48-II"
  %tagline = ##f
  copyright = "R2-23"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'1 sib la8 sol4 \bar "|"
    fa1 sol la8 re,4 \bar "||"
    la'1^\markup{ + } sol4 \bar "|."
  }
}