\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 29"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key g \minor
    \cadenzaOn
    \exportOK g'\breve bes1 a4
    \bar "|"
    \exportOK c\breve bes1 g4
    \bar "|."
  }
}