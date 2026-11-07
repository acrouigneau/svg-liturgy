\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 140"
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
    \exportOK f'\breve g4
    \bar "|"
    \exportOK g\breve a4
    \bar "|"
    \exportOK a\breve bes4
    \bar "|"
    \exportOK g\breve bes1 a4
    \bar "|."
  }
}