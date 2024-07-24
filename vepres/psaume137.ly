\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 137"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'1 \stemOn sol4
    \bar "|"
    \stemOff la1 \stemOn si4
    \bar "|"
    \stemOff la1 \stemOn sol8 fa4
    \bar "|"
    \stemOff la1 \stemOn sol8 mi4
    \bar "|."
  }
}