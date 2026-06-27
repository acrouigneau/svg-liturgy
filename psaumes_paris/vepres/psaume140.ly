\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 140"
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
    \exportOK fa'\breve sol4
    \bar "|"
    \exportOK sol\breve la4
    \bar "|"
    \exportOK la\breve sib4
    \bar "|"
    \exportOK sol\breve sib1 la4
    \bar "|."
  }
}