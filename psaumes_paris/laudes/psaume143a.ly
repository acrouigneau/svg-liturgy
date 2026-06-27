\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 143"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key do \major
    \cadenzaOn
    \exportOK sol'\breve do1 la4
    \bar "|"
    \exportOK la\breve sol1 fa4 sol4
    \flexBar
    sol\breve mi4
    \bar "|."
  }
}