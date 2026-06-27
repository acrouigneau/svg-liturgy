\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 116"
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
    \exportOK la'\breve sol1 fa4
    \bar "|"
    \exportOK do'\breve la1 sol4
    \bar "|"
    \exportOK sib\breve la4 sol4
    \bar "|"
    \exportOK sib\breve sol1 la4
    \bar "|."
  }
}