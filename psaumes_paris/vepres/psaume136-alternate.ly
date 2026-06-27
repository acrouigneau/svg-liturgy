\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 136 (alternatif)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key do \major
    ^\markup \italic "Autre Psalmodie"
    \cadenzaOn
    \exportOK la'\breve do1 si4
    \bar "|"
    \exportOK la\breve sol1 mi4
    \bar "|."
  }
}