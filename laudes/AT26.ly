\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 26"
  %tagline = ##f
  copyright = "I10"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff sol'1 \stemOn la8 sib sol4
    \bar "|"
    \stemOff fa1 \stemOn re8 fa sol4
    \bar "||"
    \stemOff sol1 \stemOn fa4
    \bar "|."
  }
}
