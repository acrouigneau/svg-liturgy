\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 131 I"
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
    \exportOK f'\breve a1 g4
    \bar "|"
    \exportOK g\breve bes1 a4
    \bar "|"
    \exportOK a\breve d1 c4
    \bar "|"
    \exportOK a\breve g1 f4
    \bar "|."
  }
}