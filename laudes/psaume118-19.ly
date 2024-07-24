\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 118-XIX"
  %tagline = ##f
  copyright = "7Hm"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'1 \stemOn la8 sol fad4
    \bar "|"
    \stemOff la1 \stemOn fad8 sol mi4
    \bar "||"
    \stemOff si1^\markup{+} \stemOn la4
    \bar "|."
  }
}