\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 134 I (vendredi III, vêpres)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    sol'1 si la4
    \bar "|"
    sol1 mi re8 mi sol4
    \bar "||"
    sol1^\markup{ + } mi4
    \bar "|."
  }
}