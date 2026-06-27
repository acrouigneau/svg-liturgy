\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 111"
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
    \exportOK la'\breve re1 do4
    \bar "|"
    \exportOK fa,\breve sib1 la4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}