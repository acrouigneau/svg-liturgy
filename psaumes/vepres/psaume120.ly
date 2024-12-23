\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 120"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    la'\breve do8 la sol4\bar "|"
    la\breve sol8 la4 \bar "||"
    la\breve ^\markup{ + } sol4 \bar "|."
  }
}