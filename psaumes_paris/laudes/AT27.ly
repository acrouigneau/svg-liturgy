\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 27"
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
    \exportOK la'\breve sol1 la4
    \bar "|"
    \exportOK la\breve sol1 mi4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}