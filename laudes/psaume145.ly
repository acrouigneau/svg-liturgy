\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 145"
  %tagline = ##f
  copyright = "6A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'1 \stemOn sib8 sol la4
    \bar "|"
    \stemOff la1 \stemOn sol8 fa sol4
    \bar "||"
    \stemOff la1^\markup{+} \stemOn sol4
    \bar "|."
  }
}