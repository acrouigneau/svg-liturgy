\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 147"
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
    \exportOK sib'\breve la4 sol4
    \bar "|"
    \exportOK sol\breve fa4 la4
    \bar "|"
    \exportOK sol\breve la1 sol4 fa4
    \bar "|"
    \exportOK fa\breve mi4 sol4
    \bar "|."
  }
}