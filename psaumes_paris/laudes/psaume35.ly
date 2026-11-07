\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 35"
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
    \exportOK a'\breve bes4 a4 g4
    \bar "|"
    \exportOK g\breve f4 d4f4
    \flexBar
    a\breve g4
    \bar "|."
  }
}