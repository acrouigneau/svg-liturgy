\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 62"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key la \major
    \cadenzaOn
    \exportOK fad'\breve sold1 la4
    \bar "|"
    \exportOK la\breve sold4
    \bar "|"
    \exportOK si\breve la1 sold4
    \bar "|"
    \exportOK sold\breve la1 fad4
    \bar "|."
  }
}