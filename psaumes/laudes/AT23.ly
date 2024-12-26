\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 23"
  tagline = ##f
  %copyright = "A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff sib'\breve \stemOn do8 sib la4
    \bar "|"
    \stemOff sol\breve \stemOn sol8 sib la4
    \bar "||"
    \stemOff sib\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}