\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 143"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key c \major
    \cadenzaOn
    \exportOK g'\breve c1 a4
    \bar "|"
    \exportOK a\breve g1 f4 g4
    \flexBar
    g\breve e4
    \bar "|."
  }
}