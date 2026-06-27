\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 56"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \exportOK sol'\breve la1 sol4
    \bar "|"
    \exportOK sol\breve fad1 mi4
    \flexBar
    sol\breve mi4
    \bar "|."
  }
}