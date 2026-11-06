\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 145"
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
    \exportOK a'\breve^\markup{1} c1 a4
    \bar "|"
    \exportOK a\breve^\markup{(2)} g1 a4
    \bar "|"
    \exportOK bes\breve^\markup{3} a4 g4
    \bar "|"
    \exportOK g\breve^\markup{4} f4 g4 a4
    \bar "|."
  }
}