\include "../../include/paramGen.ily"
\language "italiano"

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
    \key do \major
    \cadenzaOn
    \exportOK la'\breve sol4
    \bar "|"
    \exportOK la\breve si4
    \bar "|"
    \exportOK la\breve sol4 fa4
    \bar "|"
    \exportOK la\breve sol4 mi4
    \bar "|."
  }
}