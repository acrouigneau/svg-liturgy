\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 109"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn \stemUp
    \stemOff sib'\breve do\breve \stemOn sib4 \bar "|"
    \stemOff sib\breve sol\breve \stemOn \stemDown sib8 do \stemUp sib4 \bar "||"
    sib\breve ^\markup{ + } sol4 \bar "|."
  }
}