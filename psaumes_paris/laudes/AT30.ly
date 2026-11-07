\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 30"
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
    \exportOK g'\breve f4 g a4
    \bar "|"
    \exportOK g\breve f1 d4
    \bar "|."
  }
}