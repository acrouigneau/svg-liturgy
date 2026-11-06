\include "../../include/paramGen.ily"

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
    \key c \major
    \cadenzaOn
    \exportOK c'\breve <c e g>1 <c f a>4
    \bar "|"
    <e g c>\breve <c a'>1 g'4( f) <c e g>4
    \flexBar
    c\breve <a c>4
    \bar "|."
  }
}