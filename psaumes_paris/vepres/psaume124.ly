\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 124"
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
    \exportOK g'\breve as1 g4
    \bar "|"
    \exportOK bes\breve f1 g4
    \flexBar
    f\breve_\markup{Tous : Paix sur Israël} g4
    \bar "|."
  }
}