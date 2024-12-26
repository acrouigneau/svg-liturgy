\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 142"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'\breve do\breve \stemOn si8 la si4
    \bar "|"
    \stemOff si\breve la \stemOn si8 mi,4
    \bar "||"
    \stemOff si'\breve ^\markup{ + } \stemOn la4
    \bar "|."
  }
}