\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 1"
  tagline = ##f
  %copyright = "Chanter l'office"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff sib'\breve do \stemOn sol4
    \bar "|"
    \stemOff sol1fa \stemOn re8 fa sol4
    \bar "||"
    \stemOff sib\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}