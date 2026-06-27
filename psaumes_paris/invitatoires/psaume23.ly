\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 23 (invitatoire)"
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
    \exportOK re'\breve^\markup{1} mi4
    \bar "|"
    \exportOK mi\breve^\markup{2} fa1 sol4 la4
    \bar "|"
    \exportOK la\breve^\markup{(3)} sol4
    \bar "|"
    \exportOK sol\breve^\markup{4} mi1 re4 do4 re4
    \bar "|."
  }
}