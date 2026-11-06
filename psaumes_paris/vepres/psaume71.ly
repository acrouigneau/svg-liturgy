\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 71-I"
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
    \exportOK a'\breve c1 a4
    \bar "|"
    \exportOK a\breve g1 a4
    \bar "|"
    \exportOK f\breve g4
    \bar "|"
    \exportOK g\breve f1 d4
    \bar "|."
  }
}