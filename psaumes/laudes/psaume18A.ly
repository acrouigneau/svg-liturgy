\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 18A"
  tagline = ##f
  %copyright = "XC"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff la'\breve si \stemOn mi,8 la4
    \bar "|"
    \stemOff la\breve re,\breve \stemOn mi8 fad4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn fad4
    \bar "|."
  }
}