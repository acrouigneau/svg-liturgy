\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 110"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'1 sol1 \stemOn \stemDown la8 sib \stemUp la4 \bar "|"
    \stemOff la1 fa1 \stemOn mi8 re4 \bar "||"
    fa1^\markup{ + } re4 \bar "|."
  }
}