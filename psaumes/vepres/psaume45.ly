\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 45"
  tagline = ##f
  %copyright = "1B"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve sib\breve \stemOn sol8 la4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn fa8 re4 \bar "||"
    la'\breve ^\markup{ + } sol4 \bar "|."
  }
}