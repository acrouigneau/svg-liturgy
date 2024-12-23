\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 86"
  tagline = ##f
  %copyright = "3G"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff do''\breve \stemOn si8 do la4
    \bar "|"
    \stemOff si\breve sol \stemOn la4
    \bar "||"
    \stemOff do\breve ^\markup{+} \stemOn la4
    \bar "|."
  }
}