\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 19"
  tagline = ##f
  %copyright = "7A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff la'\breve \stemOn dod8 la si4
    \bar "|"
    \stemOff la\breve sol \stemOn fad4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}