\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 22"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key fa \major
    \cadenzaOn
    \exportOK la'\breve sol4 fa4
    \bar "|"
    \exportOK sol\breve re1 fa4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}