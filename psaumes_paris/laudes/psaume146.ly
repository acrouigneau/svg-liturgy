\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 146"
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
    \exportOK fis'\breve b1 a4
    \bar "|"
    \exportOK a\breve e1 fis4
    \bar "|."
  }
}