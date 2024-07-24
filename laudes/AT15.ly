\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 15"
  %tagline = ##f
  copyright = "Rem3"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'1 \stemOn la8 fa4
    \bar "|"
    \stemOff sol1 \stemOn la8 re,4
    \bar "||"
    \stemOff fa1 \stemOn mi4
    \bar "|."
  }
}