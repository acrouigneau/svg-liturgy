\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 112"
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
    \exportOK la'\breve sib1 do4
    \bar "|"
    \exportOK fa,\breve sol1 la4
    \bar "|."
  }
}