\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 41"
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
    \exportOK bes'\breve a4 g f4
    \bar "|"
    \exportOK g\breve f4 es f4
    \bar "|."
  }
}