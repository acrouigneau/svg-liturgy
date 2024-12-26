\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 2"
  tagline = ##f
  %copyright = ""
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff re'\breve fa \stemOn sol4
    \bar "|"
    \stemOff do\breve sib\breve \stemOn la8 sol4
    \bar "||"
    \stemOff re\breve ^\markup{ + } \stemOn do4
    \bar "|."
  }
}