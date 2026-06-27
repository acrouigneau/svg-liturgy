\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 149"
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
    \exportOK la'\breve sol1 fa4
    \bar "|"
    \exportOK do'\breve sib1 la4
    \bar "|"
    \exportOK re\breve do1 sib4
    \bar "|"
    \exportOK do\breve sib1 la4
    \bar "|"
    \exportOK re,\breve mi1 fa4
    \bar "|"
    \exportOK do'\breve sib1 la4
    \bar "|."
  }
}