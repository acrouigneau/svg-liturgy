\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 46"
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
    \exportOK g'\breve bes1 g4
    \bar "|"
    \exportOK bes\breve f1 g4
    \bar "|."
  }
}