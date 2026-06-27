\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 131 I"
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
    \exportOK fa'\breve la1 sol4
    \bar "|"
    \exportOK sol\breve sib1 la4
    \bar "|"
    \exportOK la\breve re1 do4
    \bar "|"
    \exportOK la\breve sol1 fa4
    \bar "|."
  }
}