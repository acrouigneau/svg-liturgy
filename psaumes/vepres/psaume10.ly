\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 10"
  tagline = ##f
  %copyright = "I70"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    sib'\breve sol8 lab sib4 \bar "|"
    lab\breve sol8 fa sol4\bar "||"
    \stemOff sib\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}