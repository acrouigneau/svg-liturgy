\include "../../include/paramGen.ily"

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
    \key g \major
    \cadenzaOn
    \exportOK b'\breve a4 g4
    \bar "|"
    \exportOK a\breve e1 g4
    \flexBar
    b\breve a4
    \bar "|."
  }
}