\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 15"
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
    \exportOK sol'\breve si1 la4
    \bar "|"
    \exportOK sol\breve mi1 sol4
    \flexBar
    sol\breve mi4
    \bar "|."
  }
}