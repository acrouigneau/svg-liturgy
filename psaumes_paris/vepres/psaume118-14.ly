\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 118-XIV"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key g \minor
    \cadenzaOn
    \exportOK g'\breve f4
    \bar "|"
    \exportOK g\breve a4
    \bar "|"
    \exportOK bes\breve a4
    \bar "|"
    \exportOK a\breve g4
    \bar "|."
  }
}
