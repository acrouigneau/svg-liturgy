\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 15"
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
    \exportOK la'\breve do1 la4
    \bar "|"
    \exportOK la\breve sol1 la4
    \bar "|"
    \exportOK sib\breve la4 sol4
    \bar "|"
    \exportOK sol\breve fa4 sol la4
    \bar "|."
  }
}