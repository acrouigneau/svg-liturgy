\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 146"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key re \major
    \cadenzaOn
    \exportOK fad'\breve si1 la4
    \bar "|"
    \exportOK la\breve mi1 fad4
    \bar "|."
  }
}