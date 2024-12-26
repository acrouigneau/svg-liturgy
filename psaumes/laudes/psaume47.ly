\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 47"
  tagline = ##f
  %copyright = "Q2"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve  sol \stemOn la4
    \bar "|"
    \stemOff la\breve fa \stemOn sol4
    \bar "|"
    \stemOff sib\breve la \stemOn sib4
    \bar "|"
    \stemOff sib\breve sol \stemOn la4
    \bar "|."
  }
}