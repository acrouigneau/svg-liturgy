\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 89"
  tagline = ##f
  %copyright = "A(-1t)"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \minor
    \cadenzaOn
    \stemOff lab'\breve \stemOn sib8 lab sol4
    \bar "|"
    \stemOff fa\breve \stemOn fa8 lab sol4
    \bar "||"
    \stemOff lab\breve ^\markup{+} \stemOn fa4
    \bar "|."
  }
}
