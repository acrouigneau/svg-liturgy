\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 138 I"
  tagline = ##f
  %copyright = "F"
}

voltaOption =     \markup {\text {"(3)"}}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    si'\breve la8 si do si4 \bar "|"
    si\breve sol8 mi la4 \bar "||"
    si\breve ^\markup{ + } la4 \bar "|."
  }
}