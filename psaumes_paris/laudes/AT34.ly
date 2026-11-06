\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 34"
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
    \exportOK g'\breve fis4
    \bar "|"
    \exportOK a\breve g1 fis4
    \flexBar
    g\breve e4
    \bar "|."
  }
}