\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 120"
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
    \exportOK sib'\breve la4 sol4
    \bar "|"
    \exportOK la\breve fa1 sol4
    \bar "|"
    \exportOK sib\breve re4 do4
    \bar "|"
    \exportOK sib\breve la1 do4 sol4
    \bar "|."
  }
}