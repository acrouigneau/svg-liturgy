\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 36"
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
    \exportOK a'\breve b1 fis4
    \bar "|"
    \exportOK fis\breve e1 fis4
    \bar "|."
  }
}