\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 38"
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
    \exportOK si'\breve la4 sol4
    \bar "|"
    \exportOK la\breve mi1 sol4
    \flexBar
    si\breve la4
    \bar "|."
  }
}