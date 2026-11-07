\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 109"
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
    \exportOK bes\breve g1 bes4 c4 bes4
    \bar "|."
  }
}