\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 149"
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
    \exportOK a'\breve g1 f4
    \bar "|"
    \exportOK c'\breve bes1 a4
    \bar "|"
    \exportOK d\breve c1 bes4
    \bar "|"
    \exportOK c\breve bes1 a4
    \bar "|"
    \exportOK d,\breve e1 f4
    \bar "|"
    \exportOK c'\breve bes1 a4
    \bar "|."
  }
}