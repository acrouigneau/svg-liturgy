\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 48-II"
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
    \exportOK la'\breve sol1 la4
    \bar "|"
    \exportOK la\breve fa1 sol4
    \bar "|"
    \exportOK sib\breve la1 sib4
    \bar "|"
    \exportOK sib\breve sol1 la4
    \bar "|."
  }
}