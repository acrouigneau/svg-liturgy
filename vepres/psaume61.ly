\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 61"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff la'1 si1 \stemOn sol4
    \bar "|"
    \stemOff sol1 fad1 \stemOn la4
    \bar "||"
    \stemOff la1^\markup{ + } \stemOn sol4
    \bar "|."
  }
}