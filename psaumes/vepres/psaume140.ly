\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 140"
  tagline = ##f
  %copyright = "2B (-1,5t)"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    sol'\breve sol la8 sol4 \bar "|"
    sol\breve sol fad8 re mi4 \bar "||"
    sol\breve ^\markup{ + } mi4 \bar "|."
  }
}