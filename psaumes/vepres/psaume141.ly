\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 141"
  tagline = ##f
  %copyright = "3G"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    do''\breve si8 do la4 \bar "|"
    si\breve sol la4 \bar "||"
    do\breve ^\markup{ + } la4 \bar "|."
  }
}