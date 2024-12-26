\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 124"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'\breve lab\breve \stemOn sol4
    \bar "|"
    \stemOff sib\breve fa\breve \stemOn sol4
    \bar "||"
    sol\breve ^\markup{ + } fa4
    \bar "|."
  }
}