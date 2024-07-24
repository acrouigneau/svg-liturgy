\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 91"
  %tagline = ##f
  copyright = "4C"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'1 \stemOn sol8 la si4
    \bar "|"
    \stemOff la1 \stemOn si8 sol mi4
    \bar "||"
    \stemOff la1^\markup{+} \stemOn sol4
    \bar "|."
  }
}