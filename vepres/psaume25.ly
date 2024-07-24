\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 25"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'1 \stemOn sol8 fa4
    \bar "|"
    \stemOff sol1 re1 \stemOn fa4
    \bar "||"
    \stemOff la1^\markup{+} \stemOn sol4
    \bar "|."
  }
}