\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 114"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve do\breve \stemOn sol4 \bar "|"
    \stemOff sol\breve \stemOn fa8 la4 \bar "||"
    la\breve ^\markup{ + } sol4\bar "|."
  }
}