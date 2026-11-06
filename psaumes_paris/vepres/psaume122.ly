\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 122"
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
    \exportOK bes'\breve c1 bes4
    \bar "|"
    \exportOK bes\breve a1 g4
    \flexBar
    bes\breve g4
    \bar "|."
  }
}