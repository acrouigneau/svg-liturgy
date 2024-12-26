\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 143 (alternatif)"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve sib la8 sol4 \bar "|"
    fa\breve sol la8 re,4 \bar "||"
    la'\breve ^\markup{ + } sol4 \bar "|."
  }
}