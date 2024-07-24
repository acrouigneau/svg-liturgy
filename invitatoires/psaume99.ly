\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 99 (invitatoire)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff re'1 mi \stemOn sol4
    \bar "|"
    \stemOff sol1 si \stemOn la4
    \bar "|"
    \stemOff sol1 mi \stemOn sol4
    \bar "|."
  }
}