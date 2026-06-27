\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 41"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sib \major
    \cadenzaOn
    \exportOK sib'\breve la4 sol fa4
    \bar "|"
    \exportOK sol\breve fa4 mib fa4
    \bar "|."
  }
}