\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique de l'Ancien Testament 40"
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
    \exportOK sol'\breve^\markup{ soliste } fad1 sol4
    \bar "|"
    \exportOK si\breve^\markup{ TOUS } la4
    \bar "|"
    \exportOK si\breve^\markup{ soliste } sol4
    \bar "|"
    \exportOK la\breve^\markup{ TOUS } si4
    \bar "|."
  }
}
