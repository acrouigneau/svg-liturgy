\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 113B"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key do \major
    \cadenzaOn
    \exportOK la'\breve do1 la4
    \bar "|"
    \exportOK la\breve sol1 fa4 re4
    \flexBar
    la'\breve sol4
    \bar "|."
  }
}