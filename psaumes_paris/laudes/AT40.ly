\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 40"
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
    \exportOK g'\breve^\markup{ soliste } fis1 g4
    \bar "|"
    \exportOK b\breve^\markup{ TOUS } a4
    \bar "|"
    \exportOK b\breve^\markup{ soliste } g4
    \bar "|"
    \exportOK a\breve^\markup{ TOUS } b4
    \bar "|."
  }
}
