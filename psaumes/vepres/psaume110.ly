\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 110"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'\breve sol\breve \stemOn \stemDown la8 sib \stemUp la4 \bar "|"
    \stemOff la\breve fa\breve \stemOn mi8 re4 \bar "||"
    fa\breve ^\markup{ + } re4 \bar "|."
  }
}