\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 45"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key fa \major
    \cadenzaOn
    \exportOK la'\breve sib1 sol4 la4
    \bar "|"
    \exportOK la\breve sol1 fa4 re4
    \bar "|."
  }
}