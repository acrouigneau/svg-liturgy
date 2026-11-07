\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 150"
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
    \exportOK a'\breve c4
    \bar "|"
    \exportOK f,\breve g1 a4
    \bar "|"
    \exportOK bes\breve a4 g4
    \bar "|"
    \exportOK g\breve f1 g4
    \bar "|."
  }
}