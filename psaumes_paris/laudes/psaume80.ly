\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 80"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key es \major
    \cadenzaOn
    \exportOK bes'\breve c1 g4
    \bar "|"
    \exportOK g\breve f1 g4
    \flexBar
    bes\breve g4
    \bar "|."
  }
}