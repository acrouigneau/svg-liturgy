\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 41"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'1 \stemOn fa8 sol lab4
    \bar "|"
    \stemOff lab1 \stemOn sol8 fa sol4
    \bar "||"
    \stemOff sol1^\markup{+} \stemOn fa4
    \bar "|."
  }
}