\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 96"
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
    \exportOK bes'\breve g1 bes4
    \bar "|"
    \exportOK a\breve f1 g4
    \flexBar
    bes\breve g4
    \bar "|."
  }
}