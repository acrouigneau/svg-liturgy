\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 40"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve do\breve \stemOn si4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn mi4 \bar "||"
    la\breve ^\markup{ + } sol4 \bar "|."
  }
}