\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 23"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key c \major
    \cadenzaOn
    \exportOK e'\breve g1 a4
    \bar "|"
    \exportOK a\breve g1 f4 e4
    \flexBar
    e\breve d4
    \bar "|."
  }
}