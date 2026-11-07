\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 141"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key a \major
    \cadenzaOn
    \exportOK a'\breve cis1 b4
    \bar "|"
    \exportOK a\breve gis1 fis4 a4
    \bar "|."
  }
}