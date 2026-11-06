\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 142"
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
    \exportOK g'\breve bes1 a4
    \bar "|"
    \exportOK g\breve f1 d4
    \flexBar
    g\breve f4
    \bar "|."
  }
}