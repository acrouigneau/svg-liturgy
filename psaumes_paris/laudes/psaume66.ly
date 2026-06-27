\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 66"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \exportOK sol'\breve mi1 sol4
    \bar "|"
    \exportOK sol\breve la1 sol4
    \bar "|"
    \exportOK sol\breve mi4
    \bar "|"
    \exportOK mi\breve re4 do4 re4
    \bar "|."
  }
}