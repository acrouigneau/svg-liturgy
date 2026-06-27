\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 28"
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
    <re' la'>\breve <mi si'>1 <fad la>4
    \bar "|"
    <fad la>\breve <re fad>1 <mi la>4
    \flexBar
    <re la'>\breve <si fad'>4
    \bar "|."
  }
}