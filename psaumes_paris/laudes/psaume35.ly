\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 35"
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
    \exportOK la'\breve sib4 la4 sol4
    \bar "|"
    \exportOK sol\breve fa4 re4fa4
    \flexBar
    la\breve sol4
    \bar "|."
  }
}