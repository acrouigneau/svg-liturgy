\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 150"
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
    \exportOK la'\breve do4
    \bar "|"
    \exportOK fa,\breve sol1 la4
    \bar "|"
    \exportOK sib\breve la4 sol4
    \bar "|"
    \exportOK sol\breve fa1 sol4
    \bar "|."
  }
}