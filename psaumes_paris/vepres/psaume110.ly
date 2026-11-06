\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 110"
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
    \exportOK f'\breve g1 a4 bes4 a4
    \bar "|"
    \exportOK a\breve f1 e4 d4
    \bar "|."
  }
}