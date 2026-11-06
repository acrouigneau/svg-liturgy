\include "../../include/paramGen.ily"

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
    \key a \major
    \cadenzaOn
    \exportOK e'\breve fis1 a4
    \bar "|"
    \exportOK a\breve cis1 b4
    \bar "|"
    \exportOK a\breve fis1 a4
    \bar "|."
  }
}