\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 48-II"
  tagline = ##f
  %copyright = "R2-23"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve sib la8 sol4 \bar "|"
    fa\breve sol la8 re,4 \bar "||"
    la'\breve ^\markup{ + } sol4 \bar "|."
  }
}