\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 137"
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
    \exportOK a'\breve g4
    \bar "|"
    \exportOK a\breve b4
    \bar "|"
    \exportOK a\breve g4 f4
    \bar "|"
    \exportOK a\breve g4 e4
    \bar "|."
  }
}