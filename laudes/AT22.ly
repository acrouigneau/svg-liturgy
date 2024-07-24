\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 22"
  %tagline = ##f
  copyright = "6G"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'1  \stemOn sol8 fa4
    \bar "|"
    \stemOff sol1 re1 \stemOn fa4
    \bar "||"
    \stemOff la\breve^\markup{+} \stemOn sol4
    \bar "|."
  }
}