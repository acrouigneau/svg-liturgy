\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 79"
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
    \exportOK a'\breve bes1 a4
    \bar "|"
    \exportOK a\breve f1 g4
    \bar "|."
  }
}