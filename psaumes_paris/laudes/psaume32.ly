\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 32"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key mib \major
    \cadenzaOn
    \exportOK sol'\breve sib1 sol4
    \bar "|"
    \exportOK sol\breve fa1 mib4 fa4
    \bar "|"
    \exportOK sib\breve do1 sib4
    \bar "|"
    \exportOK sol\breve fa1 mib4
    \bar "|."
  }
}