\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 115"
  tagline = ##f
  %copyright = "6A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve \stemUp sib8 sol la4 \bar "|"
    la\breve sol8 fa sol4 \bar "||"
    la\breve ^\markup{ + } sol4 \bar "|."
  }
}