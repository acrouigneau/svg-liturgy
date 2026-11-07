\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 62"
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
    \exportOK fis'\breve gis1 a4
    \bar "|"
    \exportOK a\breve gis4
    \bar "|"
    \exportOK b\breve a1 gis4
    \bar "|"
    \exportOK gis\breve a1 fis4
    \bar "|."
  }
}