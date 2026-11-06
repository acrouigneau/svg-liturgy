\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 1"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key bes \major
    \cadenzaOn
    \exportOK g'\breve bes1 a4 g4
    \bar "|"
    \exportOK g\breve f1 d4 f g4
    \flexBar
    g\breve f4
    \bar "|."
  }
}