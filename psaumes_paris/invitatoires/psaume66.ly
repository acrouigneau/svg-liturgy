\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 66 (invitatoire)"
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
    \exportOK c'\breve f1 a4
    \bar "|"
    \exportOK a\breve g1 f4
    \bar "|"
    \exportOK f\breve e4 d4
    \bar "|"
    \exportOK d\breve f4 g4
    \bar "|."
  }
}