\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 23"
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
    \exportOK mi'\breve sol1 la4
    \bar "|"
    \exportOK la\breve sol1 fa4 mi4
    \flexBar
    mi\breve re4
    \bar "|."
  }
}