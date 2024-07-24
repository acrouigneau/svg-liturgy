\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 46"
  %tagline = ##f
  copyright = "PH"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'1 sib1 \stemOn sol4
    \bar "|"
    \stemOff lab1 fa1 \stemOn sol4
    \bar "||"
    \stemOff sol1^\markup{+} \stemOn fa4
    \bar "|."
  }
}