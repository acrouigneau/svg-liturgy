\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 5"
  tagline = ##f
  %copyright = "3H"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve do\breve \stemOn la4
    \bar "|"
    \stemOff la\breve sol \stemOn mi4
    \bar "||"
    \stemOff la\breve \stemOn sol4
    \bar "|."
  }
}