\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 26"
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
    \exportOK g'\breve a1 e4
    \bar "|"
    \exportOK e\breve d1 e4
    \bar "|."
  }
}
