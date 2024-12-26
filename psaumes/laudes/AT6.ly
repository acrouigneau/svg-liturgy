\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 6"
  tagline = ##f
  %copyright = "8D(-1/2t)"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key la \major
    \cadenzaOn
    \stemOff la'\breve \stemOn si4
    \bar "|"
    \stemOff la\breve fad \stemOn mi4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn fad4
    \bar "|."
  }
}