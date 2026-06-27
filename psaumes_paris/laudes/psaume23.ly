\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 23"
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
    \exportOK sib'\breve do1 sib4
    \bar "|"
    \exportOK sib\breve sol1 fa4
    \flexBar
    sib\breve sol4
    \bar "|."
  }
}