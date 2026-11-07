\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 76"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key g \major
    \cadenzaOn
    \exportOK g'\breve b1 a4
    \bar "|"
    \exportOK fis\breve a1 g4
    \flexBar
    g\breve e4
    \bar "|."
  }
}