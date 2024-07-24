\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 38"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'1 \stemOn la8 sol4
    \bar "|"
    \stemOff la1 mi1 \stemOn sol4
    \bar "||"
    \stemOff si1^\markup{ + } \stemOn la4
    \bar "|."
  }
}