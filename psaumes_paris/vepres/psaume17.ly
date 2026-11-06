\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 17"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    \exportOK a'\breve g4 f4
    \bar "|"
    \exportOK f\breve g1 a4
    \flexBar
    a\breve g4
    \bar "|."
  }
}