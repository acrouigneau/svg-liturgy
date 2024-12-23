\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 136"
  %tagline = ##f
  copyright = "3H"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    la'\breve do si4 \bar "|"
    la\breve sol la8 sol mi4 \bar "||"
    la\breve ^\markup{ + }  sol4 \bar "|."
  }
}