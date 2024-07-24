\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 19"
  %tagline = ##f
  copyright = "7A"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff la'1 \stemOn dod8 la si4
    \bar "|"
    \stemOff la1 sol \stemOn fad4
    \bar "||"
    \stemOff la1^\markup{ + } \stemOn sol4
    \bar "|."
  }
}