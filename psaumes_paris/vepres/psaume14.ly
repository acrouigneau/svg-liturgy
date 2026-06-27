\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 14"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key mib \major
    \cadenzaOn
    \exportOK sib'\breve do1 sol4
    \bar "|"
    \exportOK sol\breve fa1 sol4
    \flexBar
    sib\breve sol4
    \bar "|."
  }
}