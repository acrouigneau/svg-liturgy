\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 3"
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
    \exportOK a'\breve g1 a4
    \bar "|"
    \exportOK a\breve f1 d4
    \flexBar
    a'\breve g4
    \bar "|."
  }
}