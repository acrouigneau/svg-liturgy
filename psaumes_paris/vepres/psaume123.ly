\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 123"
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
    \exportOK b'\breve a1 b4
    \bar "|"
    \exportOK b\breve g1 e4
    \flexBar
    b'\breve a4
    \bar "|."
  }
}