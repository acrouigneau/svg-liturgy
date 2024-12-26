\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 38"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'\breve \stemOn la8 sol4
    \bar "|"
    \stemOff la\breve mi\breve \stemOn sol4
    \bar "||"
    \stemOff si\breve ^\markup{ + } \stemOn la4
    \bar "|."
  }
}