\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 148"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key mib \major
    \cadenzaOn
    \exportOK sol'\breve fa1 mib4
    \bar "|"
    \exportOK sib'\breve sol1 fa4
    \bar "|"
    \exportOK lab\breve sol4 fa4
    \bar "|"
    \exportOK lab\breve fa1 sol4
    \bar "|."
  }
}