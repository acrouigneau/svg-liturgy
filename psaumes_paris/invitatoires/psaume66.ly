\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 66 (invitatoire)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key fa \major
    \cadenzaOn
    \exportOK do'\breve fa1 la4
    \bar "|"
    \exportOK la\breve sol1 fa4
    \bar "|"
    \exportOK fa\breve mi4 re4
    \bar "|"
    \exportOK re\breve fa4 sol4
    \bar "|."
  }
}