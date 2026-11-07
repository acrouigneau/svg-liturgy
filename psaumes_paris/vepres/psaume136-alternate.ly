\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 136 (alternatif)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key c \major
    ^\markup \italic "Autre Psalmodie"
    \cadenzaOn
    \exportOK a'\breve c1 b4
    \bar "|"
    \exportOK a\breve g1 e4
    \bar "|."
  }
}