\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 26"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff si'\breve la\breve \stemOn si4
    \bar "|"
    \stemOff si\breve la\breve \stemOn sol8 fad4
    \bar "||"
    \stemOff si\breve ^\markup{ + } \stemOn la4
    \bar "|."
  }
}