\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 91"
  tagline = ##f
  %copyright = "4C"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve \stemOn sol8 la si4
    \bar "|"
    \stemOff la\breve \stemOn si8 sol mi4
    \bar "||"
    \stemOff la\breve ^\markup{+} \stemOn sol4
    \bar "|."
  }
}