\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 56"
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
    \exportOK a'\breve b1 g4
    \bar "|"
    \exportOK g\breve fis1 a4
    \flexBar
    a\breve g4
    \bar "|."
  }
}