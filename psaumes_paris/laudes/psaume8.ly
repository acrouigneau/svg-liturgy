\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 8"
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
    \exportOK re'\breve fad1 la4
    \bar "|"
    \exportOK la\breve si1 la4
    \bar "|"
    \exportOK la4 fad\breve sold1 fad4
    \bar "|"
    \exportOK fad mi\breve fad1 re4
    \bar "|."
  }
}