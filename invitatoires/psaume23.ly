\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 23"
  tagline = ##f
  %copyright = "I36"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'1 sol8 si8 \stemOn la4
    \bar "|"
    \stemOff si\breve sol8 mi8 \stemOn la4
    \bar "||"
    \stemOff si\breve ^\markup{ + } \stemOn la4
    \bar "|."
  }
}