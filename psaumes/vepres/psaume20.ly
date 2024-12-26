\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 20"
  tagline = ##f
  %copyright = "4C"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    la'\breve sol8 la si4 \bar "|"
    la\breve si8 sol mi4 \bar "||"
    la\breve ^\markup{ + } sol4 \bar "|."
  }
}