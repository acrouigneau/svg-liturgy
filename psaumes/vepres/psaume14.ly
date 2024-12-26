\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 14"
  tagline = ##f
  %copyright = "D29"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sib'\breve do\breve \stemOn sol4
    \bar "|"
    \stemOff sol\breve fa\breve \stemOn sol4
    \bar "||"
    \stemOff sib\breve ^\markup{+} \stemOn sol4
    \bar "|."
  }
}