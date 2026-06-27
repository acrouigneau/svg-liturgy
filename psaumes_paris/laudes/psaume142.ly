\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 142"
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
    \exportOK sol'\breve sib1 la4
    \bar "|"
    \exportOK sol\breve fa1 re4
    \flexBar
    sol\breve fa4
    \bar "|."
  }
}