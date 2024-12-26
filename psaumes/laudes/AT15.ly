\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 15"
  tagline = ##f
  %copyright = "Rem3"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'\breve \stemOn la8 fa4
    \bar "|"
    \stemOff sol\breve \stemOn la8 re,4
    \bar "||"
    \stemOff fa\breve \stemOn mi4
    \bar "|."
  }
}