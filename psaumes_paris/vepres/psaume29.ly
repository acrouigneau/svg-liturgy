\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 29"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \minor
    \cadenzaOn
    \exportOK sol'\breve sib1 la4
    \bar "|"
    \exportOK do\breve sib1 sol4
    \bar "|."
  }
}