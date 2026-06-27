\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 134 (lundi IV, laudes)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key do \major
    \cadenzaOn
    \exportOK do'\breve <do mi sol>1 <do fa la>4
    \bar "|"
    <mi sol do>\breve <do la'>1 sol'4( fa) <do mi sol>4
    \flexBar
    do\breve <la do>4
    \bar "|."
  }
}