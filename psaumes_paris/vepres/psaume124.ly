\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 124"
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
    \exportOK sol'\breve lab1 sol4
    \bar "|"
    \exportOK sib\breve fa1 sol4
    \flexBar
    fa\breve_\markup{Tous : Paix sur Israël} sol4
    \bar "|."
  }
}