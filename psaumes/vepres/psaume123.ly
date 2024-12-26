\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 123"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'\breve la\breve \stemOn si4
    \bar "|"
    \stemOff si\breve sol\breve \stemOn mi4
    \bar "||"
    \stemOff si'\breve ^\markup{ + } \stemOn la4
    \bar "|."
  }
}