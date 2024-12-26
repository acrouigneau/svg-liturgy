\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 28"
  tagline = ##f
  %copyright = "4E"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff mi'\breve sol \stemOn la4
    \bar "|"
    \stemOff la\breve sol \stemOn mi4
    \bar "||"
    \stemOff mi\breve ^\markup{ + } \stemOn re4
    \bar "|."
  }
}