\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 98"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'1 fa \stemOn sol4
    \bar "|"
    \stemOff sol1 fa \stemOn fa4
    \bar "||"
    \stemOff la1^\markup{ + } \stemOn sol4
    \bar "|."
  }
}
