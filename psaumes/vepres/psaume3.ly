\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 35"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve sol\breve \stemOn la4
    \bar "|"
    \stemOff la\breve fa\breve \stemOn re4
    \bar "||"
    \stemOff la'\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}