\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 56"
  %tagline = ##f
  copyright = "3H"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'1 do \stemOn si4
    \bar "|"
    \stemOff la1 sol \stemOn la8 sol mi4
    \bar "||"
    \stemOff la1^\markup{+} \stemOn sol4
    \bar "|."
  }
}