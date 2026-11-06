\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 113B"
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
    \exportOK a'\breve c1 a4
    \bar "|"
    \exportOK a\breve g1 f4 d4
    \flexBar
    a'\breve g4
    \bar "|."
  }
}