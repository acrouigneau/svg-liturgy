\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 143"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve sib \stemOn la8 sol4
    \bar "|"
    \stemOff fa\breve sol \stemOn la8 re,4
    \bar "||"
    \stemOff la'\breve ^\markup{+} \stemOn sol4
    \bar "|."
  }
}