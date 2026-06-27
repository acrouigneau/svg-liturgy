\include "../../include/paramGen.ily"
\language "italiano"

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
    \key fa \major
    \cadenzaOn
    <la' fa>\breve <sol do,>4 <fa re>4
    \bar "|"
    <fa re>\breve <sol do,>1 <la fa>4
    \flexBar
    <la fa>\breve <sol do,>4
    \bar "|."
  }
}