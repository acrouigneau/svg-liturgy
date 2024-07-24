\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 147"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff sib'1 \stemOn la4 sol4
    \bar "|"
    \stemOff sol1 \stemOn fa4 la4
    \bar "|"
    \stemOff sol1 la1  \stemOn sol4fa4
    \bar "|"
    \stemOff fa1 \stemOn mi4 sol4
    \bar "|."
  }
}