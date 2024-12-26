\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 137"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve \stemOn sol4
    \bar "|"
    \stemOff la\breve \stemOn si4
    \bar "|"
    \stemOff la\breve \stemOn sol8 fa4
    \bar "|"
    \stemOff la\breve \stemOn sol8 mi4
    \bar "|."
  }
}