\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 150"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'1 \stemOn do4
    \bar "|"
    \stemOff fa,1 sol1 \stemOn la4
    \bar "|"
    \stemOff sib1 \stemOn la8 sol4
    \bar "|"
    \stemOff sol1 fa1 \stemOn sol4
    \bar "|."
  }
}