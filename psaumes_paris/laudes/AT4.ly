\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 4"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key la \major
    \cadenzaOn
    \exportOK mi'\breve fad1 la4
    \bar "|"
    \exportOK la\breve dod1 si4
    \bar "|"
    \exportOK la\breve fad1 la4
    \bar "|."
  }
}