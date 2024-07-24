\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 131 I"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'1 la1 \stemOn sol4
    \bar "|"
    \stemOff sol1 sib1 \stemOn la4
    \bar "|"
    \stemOff la1 re1 \stemOn do4
    \bar "|"
    \stemOff la1 sol1 \stemOn fa4
    \bar "|."
  }
}