\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 36"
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
    \exportOK la'\breve si1 fad4
    \bar "|"
    \exportOK fad\breve mi1 fad4
    \bar "|."
  }
}