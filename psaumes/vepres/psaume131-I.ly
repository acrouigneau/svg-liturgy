\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 13\breve I"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \major
    \cadenzaOn
    \stemOff fa'\breve la\breve \stemOn sol4
    \bar "|"
    \stemOff sol\breve sib\breve \stemOn la4
    \bar "|"
    \stemOff la\breve re\breve \stemOn do4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn fa4
    \bar "|."
  }
}