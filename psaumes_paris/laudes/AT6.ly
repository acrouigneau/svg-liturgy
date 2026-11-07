\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 6"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key d \major
    \cadenzaOn
    \exportOK fis'\breve g1 a4
    \bar "|"
    \exportOK d,\breve e1 fis4
    \flexBar
    fis\breve e4
    \bar "|."
  }
}