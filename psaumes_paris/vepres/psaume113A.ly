\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 113 A"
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
    \exportOK la'\breve sol4
    \bar "|"
    \exportOK sib\breve la1 sol4 fa4
    \bar "|"
    \exportOK sol\breve fa4 sol4
    \bar "|"
    \exportOK re\breve fa1 mi4 re4
    \bar "|."
  }
}