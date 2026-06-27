\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 114"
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
    \exportOK la'\breve do1 sol4
    \bar "|"
    \exportOK sol\breve fa4 la4
    \bar "|."
  }
}