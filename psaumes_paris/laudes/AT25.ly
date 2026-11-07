\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 25"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    \exportOK a'\breve g4 f4
    \bar "|"
    \exportOK g\breve d1 f4
    \flexBar
    a\breve g4
    \bar "|."
  }
}