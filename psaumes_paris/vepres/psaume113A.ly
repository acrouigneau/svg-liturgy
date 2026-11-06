\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 113 A"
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
    \exportOK a'\breve g4
    \bar "|"
    \exportOK bes\breve a1 g4 f4
    \bar "|"
    \exportOK g\breve f4 g4
    \bar "|"
    \exportOK d\breve f1 e4 d4
    \bar "|."
  }
}