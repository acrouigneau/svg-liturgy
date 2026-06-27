\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 110"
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
    \exportOK fa'\breve sol1 la4 sib4 la4
    \bar "|"
    \exportOK la\breve fa1 mi4 re4
    \bar "|."
  }
}