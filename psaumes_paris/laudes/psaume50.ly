\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 50"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key g \major
    \cadenzaOn
    \exportOK g'\breve e4
    \bar "|"
    \exportOK g\breve e4 g4 a4
    \bar "|"
    \exportOK b\breve g1 a4
    \bar "|"
    \exportOK a\breve g1 e4
    \bar "|."
  }
}