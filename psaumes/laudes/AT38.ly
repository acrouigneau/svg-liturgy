\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 38"
  tagline = ##f
  %copyright = "4F"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve sol \stemOn la8 si la4
    \bar "|"
    \stemOff la\breve sol \stemOn fa8 mi4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}