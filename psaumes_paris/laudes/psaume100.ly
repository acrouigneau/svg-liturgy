\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 100"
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
    \exportOK f\breve g4
    \bar "|"
    \exportOK bes\breve a4 g4
    \bar "|"
    \exportOK g\breve f4 g4 a4
    \bar "|."
  }
}