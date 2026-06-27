\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 134 I (vendredi III, vêpres)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sib \major
    \cadenzaOn
    \exportOK fa'\breve sol1 sib4
    \bar "|"
    \exportOK sib\breve sol1 fa4
    \flexBar
    fa\breve re4
    \bar "|."
  }
}