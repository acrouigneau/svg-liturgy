\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 96"
  tagline = ##f
  %copyright = "Domaj9"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff do''\breve \stemOn la4
    \bar "|"
    \stemOff sol\breve \stemOn si8 sol la4
    \bar "||"
    \stemOff do\breve ^\markup{+} \stemOn si4
    \bar "|."
  }
}