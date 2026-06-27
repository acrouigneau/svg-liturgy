\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 46"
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
    \exportOK sib\breve fa1 sol4
    \bar "|."
  }
}