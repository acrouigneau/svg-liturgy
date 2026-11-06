\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 130"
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
    \exportOK g\breve a4
    \bar "|."
  }
}