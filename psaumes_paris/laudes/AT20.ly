\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 20"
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
    \exportOK bes'\breve c1 bes4
    \bar "|"
    \exportOK bes\breve g1 bes4
    \bar "|."
  }
}