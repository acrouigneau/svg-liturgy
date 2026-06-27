\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 141"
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
    \exportOK la'\breve dod1 si4
    \bar "|"
    \exportOK la\breve sold1 fad4 la4
    \bar "|."
  }
}