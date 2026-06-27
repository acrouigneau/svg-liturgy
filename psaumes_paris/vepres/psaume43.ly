\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 43"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \cadenzaOn
    \exportOK la'\breve do1 si4
    \bar "|"
    \exportOK la\breve sol1 mi4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}