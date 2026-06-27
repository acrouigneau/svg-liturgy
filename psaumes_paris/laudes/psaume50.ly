\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 50"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \exportOK sol'\breve mi4
    \bar "|"
    \exportOK sol\breve mi4 sol4 la4
    \bar "|"
    \exportOK si\breve sol1 la4
    \bar "|"
    \exportOK la\breve sol1 mi4
    \bar "|."
  }
}