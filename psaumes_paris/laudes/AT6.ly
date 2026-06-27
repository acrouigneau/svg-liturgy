\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 6"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key re \major
    \cadenzaOn
    \exportOK fad'\breve sol1 la4
    \bar "|"
    \exportOK re,\breve mi1 fad4
    \flexBar
    fad\breve mi4
    \bar "|."
  }
}