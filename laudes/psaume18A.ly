\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 18A"
  %tagline = ##f
  copyright = "XC"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff la'1 si \stemOn mi,8 la4
    \bar "|"
    \stemOff la1 re,1 \stemOn mi8 fad4
    \bar "||"
    \stemOff la1^\markup{ + } \stemOn fad4
    \bar "|."
  }
}