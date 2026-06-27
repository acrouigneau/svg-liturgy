\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 1"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sib \major
    \cadenzaOn
    \exportOK sol'\breve sib1 la4 sol4
    \bar "|"
    \exportOK sol\breve fa1 re4 fa sol4
    \flexBar
    sol\breve fa4
    \bar "|."
  }
}