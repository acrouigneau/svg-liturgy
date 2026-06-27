\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 83"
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
    \exportOK sib\breve sol1 la4
    \bar "|."
  }
}