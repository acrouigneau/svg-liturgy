\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 150"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff la'\breve \stemOn do4
    \bar "|"
    \stemOff fa,\breve sol\breve \stemOn la4
    \bar "|"
    \stemOff sib\breve \stemOn la8 sol4
    \bar "|"
    \stemOff sol\breve fa\breve \stemOn sol4
    \bar "|."
  }
}