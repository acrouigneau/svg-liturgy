\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 125"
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
    \exportOK la'\breve fa1 sol4
    \bar "|"
    \exportOK sol\breve sib1 la4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}