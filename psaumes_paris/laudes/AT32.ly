\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 32"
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
    \exportOK a'\breve c1 b4
    \bar "|"
    \exportOK a\breve g1 e4 g a4
    \flexBar
    a\breve g4
    \bar "|."
  }
}