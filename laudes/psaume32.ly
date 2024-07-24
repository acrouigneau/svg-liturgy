\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 32"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'1 sib \stemOn sol4
    \bar "|"
    \stemOff sol1 fa  \stemOn mib8 fa4
    \bar "|"
    \stemOff sib1 do \stemOn sib4
    \bar "|"
    \stemOff sol1 fa \stemOn mib4
    \bar "|."
  }
}