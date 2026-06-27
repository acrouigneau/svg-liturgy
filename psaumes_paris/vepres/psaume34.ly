\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 34"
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
    \exportOK sol'\breve fad4
    \bar "|"
    \exportOK la\breve sol1 mi4
    \flexBar
    sol\breve mi4
    \bar "|."
  }
}