\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 19"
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
    \exportOK g'\breve bes1 a4
    \bar "|"
    \exportOK a\breve g1 f4 g4
    \flexBar
    g\breve f4
    \bar "|."
  }
}