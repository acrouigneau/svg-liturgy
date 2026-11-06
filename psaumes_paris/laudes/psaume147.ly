\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 147"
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
    \exportOK bes'\breve a4 g4
    \bar "|"
    \exportOK g\breve f4 a4
    \bar "|"
    \exportOK g\breve a1 g4 f4
    \bar "|"
    \exportOK f\breve e4 g4
    \bar "|."
  }
}