\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 26"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key d \major
    \cadenzaOn
    \exportOK b'\breve a1 b4
    \bar "|"
    \exportOK b\breve a1 g4 fis4
    \flexBar
    b\breve a4
    \bar "|."
  }
}