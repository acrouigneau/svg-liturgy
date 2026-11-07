\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 48-II"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    \exportOK a'\breve g1 a4
    \bar "|"
    \exportOK a\breve f1 g4
    \bar "|"
    \exportOK bes\breve a1 bes4
    \bar "|"
    \exportOK bes\breve g1 a4
    \bar "|."
  }
}