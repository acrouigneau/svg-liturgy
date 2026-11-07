\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 121"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key bes \major
    \cadenzaOn
    \repeat volta 2 {
    \exportOK bes'\breve c4
    \bar "|"
    \exportOK c\breve bes1 g4
    }
    \exportOK g\breve f1 g4
    \bar "|"
    \exportOK c\breve bes1 g4
    \bar "|."
  }
}