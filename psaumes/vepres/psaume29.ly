\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 29"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \minor
    \cadenzaOn
    \stemOff sol'\breve sib\breve \stemOn la4
    \bar "|"
    \stemOff do\breve sib\breve \stemOn sol4 \bar "||"
    sol\breve ^\markup{ + } fa4 \bar "|."
  }
}