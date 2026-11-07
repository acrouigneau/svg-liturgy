\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 39"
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
    \exportOK a'\breve c1 g4
    \bar "|"
    \exportOK g\breve f4 g a4
    \flexBar
    a\breve g4
    \bar "|."
  }
}