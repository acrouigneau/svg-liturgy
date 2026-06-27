\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 145"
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
    \exportOK la'\breve^\markup{1} do1 la4
    \bar "|"
    \exportOK la\breve^\markup{(2)} sol1 la4
    \bar "|"
    \exportOK sib\breve^\markup{3} la4 sol4
    \bar "|"
    \exportOK sol\breve^\markup{4} fa4 sol4 la4
    \bar "|."
  }
}