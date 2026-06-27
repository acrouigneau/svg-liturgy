\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 94"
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
    \exportOK re'\breve^\markup { 1 } fad1 la4
    \bar "|"
    \exportOK la\breve^\markup { 2 } si1 la4
    \bar "|"
    \exportOK la4^\markup { 3 } fad\breve sold1 fad4
    \bar "|"
    \exportOK fad4^\markup { 4 } mi\breve fad1 re4
    \bar "|"
    \exportOK si4^\markup { (5) } re\breve mi1 re4
    \bar "|"
    \exportOK re4^\markup { (6) } sol\breve mi1 re4
    \bar "|."
  }
}