\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 3"
  tagline = ##f
  %copyright = "1F"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve sol \stemOn la4
    \bar "|"
    \stemOff la\breve fa \stemOn re4
    \bar "||"
    \stemOff la'\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}