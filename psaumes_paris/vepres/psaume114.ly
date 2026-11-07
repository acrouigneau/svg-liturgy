\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 114"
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
    \exportOK a'\breve c1 g4
    \bar "|"
    \exportOK g\breve f4 a4
    \bar "|."
  }
}