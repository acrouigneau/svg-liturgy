\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 124"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'1 lab1 \stemOn sol4
    \bar "|"
    \stemOff sib1 fa1 \stemOn sol4
    \bar "||"
    sol1^\markup{ + } fa4
    \bar "|."
  }
}