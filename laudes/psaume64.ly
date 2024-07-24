\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 64"
  %tagline = ##f
  copyright = "D"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff fad'1 \stemOn mi8 fad8 sol4
    \bar "|"
    \stemOff sol1 \stemOn la8 sol fad4
    \bar "||"
    \stemOff fad1^\markup{+} \stemOn mi4
    \bar "|."
  }
}