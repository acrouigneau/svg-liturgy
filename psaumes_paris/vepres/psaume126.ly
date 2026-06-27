\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 126"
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
    \exportOK la'\breve si4
    \bar "|"
    \exportOK si\breve la1 fad4
    \bar "|"
    \exportOK fad\breve mi1 fad4
    \bar "|"
    \exportOK si\breve la1 fad4
    \bar "|."
  }
}