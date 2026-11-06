\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 44"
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
    \exportOK a'\breve^\markup{(1)} g4
    \bar "|"
    \exportOK a\breve^\markup{2} f1 g4
    \bar "|"
    \exportOK g\breve^\markup{3} bes1 a4
    \bar "|."
  }
}