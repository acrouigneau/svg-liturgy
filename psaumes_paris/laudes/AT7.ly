\include "../../include/paramGen.ily"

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
    \key g \major
    \cadenzaOn
    \exportOK d'\breve e1 g4
    \bar "|"
    \exportOK g\breve b1 a4
    \bar "|"
    \exportOK g\breve e1 g4
    \bar "|."
  }
}