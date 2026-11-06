\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 126"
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
    \exportOK a'\breve b4
    \bar "|"
    \exportOK b\breve a1 fis4
    \bar "|"
    \exportOK fis\breve e1 fis4
    \bar "|"
    \exportOK b\breve a1 fis4
    \bar "|."
  }
}