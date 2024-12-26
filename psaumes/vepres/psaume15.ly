\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 15"
  tagline = ##f
  %copyright = "6A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve sib8 sol la4 \bar "|"
    la\breve sol8 fa sol4 \bar "||"
    \stemOff sol\breve ^\markup{ + } \stemOn mi4
    \bar "|."
  }
}