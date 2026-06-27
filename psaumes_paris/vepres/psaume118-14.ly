\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 118-XIV"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \minor
    \cadenzaOn
    \exportOK sol'\breve fa4
    \bar "|"
    \exportOK sol\breve la4
    \bar "|"
    \exportOK sib\breve la4
    \bar "|"
    \exportOK la\breve sol4
    \bar "|."
  }
}
