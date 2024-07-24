\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 141"
  %tagline = ##f
  copyright = "3G"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    do''1 si8 do la4 \bar "|"
    si1 sol la4 \bar "||"
    do1^\markup{ + } la4 \bar "|."
  }
}