\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 7"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \exportOK re'\breve mi1 sol4
    \bar "|"
    \exportOK sol\breve si1 la4
    \bar "|"
    \exportOK sol\breve mi1 sol4
    \bar "|."
  }
}