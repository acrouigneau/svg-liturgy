\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 121"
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
    \repeat volta 2 {
    \exportOK sib'\breve do4
    \bar "|"
    \exportOK do\breve sib1 sol4
    }
    \exportOK sol\breve fa1 sol4
    \bar "|"
    \exportOK do\breve sib1 sol4
    \bar "|."
  }
}