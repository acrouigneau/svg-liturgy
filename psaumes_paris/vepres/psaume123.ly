\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 123"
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
    \exportOK si'\breve la1 si4
    \bar "|"
    \exportOK si\breve sol1 mi4
    \flexBar
    si'\breve la4
    \bar "|."
  }
}