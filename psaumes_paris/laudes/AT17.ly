\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 17"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    <a' f>\breve <g c,>4 <f d>4
    \bar "|"
    <f d>\breve <g c,>1 <a f>4
    \flexBar
    <a f>\breve <g c,>4
    \bar "|."
  }
}