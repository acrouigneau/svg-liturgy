\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 17"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    la'\breve sol8 fa4
    \bar "|"
    fa\breve sol\breve la4
    \bar "||"
    la\breve ^\markup{+} sol4
    \bar "|."
  }
}