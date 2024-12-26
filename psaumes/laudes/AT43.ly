\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 43"
  tagline = ##f
  %copyright = "3H"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff la'\breve do\breve \stemOn si4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn mi4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}
