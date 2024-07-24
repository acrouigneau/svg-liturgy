\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 50"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff sol'1 \stemOn mi4
    \bar "|"
    \stemOff sol1 \stemOn mi8 sol la4
    \bar "|"
    \stemOff si1 sol \stemOn la4
    \bar "|"
    \stemOff la1 sol \stemOn mi4
    \bar "|."
  }
}