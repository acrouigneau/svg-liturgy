\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 20"
  %tagline = ##f
  copyright = "4C"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    la'1 sol8 la si4 \bar "|"
    la1 si8 sol mi4 \bar "||"
    la1^\markup{ + } sol4 \bar "|."
  }
}