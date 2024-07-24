\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 5"
  %tagline = ##f
  copyright = "3H"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'1 do1 \stemOn la4
    \bar "|"
    \stemOff la1 sol \stemOn mi4
    \bar "||"
    \stemOff la1 \stemOn sol4
    \bar "|."
  }
}