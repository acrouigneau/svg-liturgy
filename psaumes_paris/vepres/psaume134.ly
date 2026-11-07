\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 134 I (vendredi III, vêpres)"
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
    \exportOK f'\breve g1 bes4
    \bar "|"
    \exportOK bes\breve g1 f4
    \flexBar
    f\breve d4
    \bar "|."
  }
}