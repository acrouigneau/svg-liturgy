\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 66"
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
    \exportOK g'\breve e1 g4
    \bar "|"
    \exportOK g\breve a1 g4
    \bar "|"
    \exportOK g\breve e4
    \bar "|"
    \exportOK e\breve d4 c4 d4
    \bar "|."
  }
}