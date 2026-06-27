\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 71-I"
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
    \exportOK fa\breve sol4
    \bar "|"
    \exportOK sol\breve fa1 re4
    \bar "|."
  }
}