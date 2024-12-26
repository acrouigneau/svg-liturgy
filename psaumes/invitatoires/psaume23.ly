\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 23"
  tagline = ##f
  %copyright = "I36"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    si'1 sol8[ si8] la4
    \bar "|"
    si\breve sol8[ mi8] la4
    \bar "||"
    si\breve ^\markup{ + } la4
    \bar "|."
  }
}