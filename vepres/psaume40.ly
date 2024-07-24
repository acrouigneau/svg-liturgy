\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 40"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'1 do1 \stemOn si4
    \bar "|"
    \stemOff la1 sol1 \stemOn mi4 \bar "||"
    la1^\markup{ + } sol4 \bar "|."
  }
}