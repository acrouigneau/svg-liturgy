\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 121"
  tagline = ##f
  %copyright = "6G"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve sol8 fa4 \bar "|"
    sol\breve re fa4 \bar "||"
    la\breve ^\markup{ + } sol4 \bar "|."
  }
}