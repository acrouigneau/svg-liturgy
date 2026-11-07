\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 116"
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
    \exportOK a'\breve g1 f4
    \bar "|"
    \exportOK c'\breve a1 g4
    \bar "|"
    \exportOK bes\breve a4 g4
    \bar "|"
    \exportOK bes\breve g1 a4
    \bar "|."
  }
}