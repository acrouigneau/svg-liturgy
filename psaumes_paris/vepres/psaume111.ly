\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 111"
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
    \exportOK a'\breve d1 c4
    \bar "|"
    \exportOK f,\breve bes1 a4
    \flexBar
    a\breve g4
    \bar "|."
  }
}