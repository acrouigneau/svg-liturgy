\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 120"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key bes \major
    \cadenzaOn
    \exportOK bes'\breve a4 g4
    \bar "|"
    \exportOK a\breve f1 g4
    \bar "|"
    \exportOK bes\breve d4 c4
    \bar "|"
    \exportOK bes\breve a1 c4 g4
    \bar "|."
  }
}