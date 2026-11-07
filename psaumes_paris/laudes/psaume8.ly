\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 8"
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
    \exportOK d'\breve fis1 a4
    \bar "|"
    \exportOK a\breve b1 a4
    \bar "|"
    \exportOK a4 fis\breve gis1 fis4
    \bar "|"
    \exportOK fis e\breve fis1 d4
    \bar "|."
  }
}