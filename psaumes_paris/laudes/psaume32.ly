\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 32"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key es \major
    \cadenzaOn
    \exportOK g'\breve bes1 g4
    \bar "|"
    \exportOK g\breve f1 es4 f4
    \bar "|"
    \exportOK bes\breve c1 bes4
    \bar "|"
    \exportOK g\breve f1 es4
    \bar "|."
  }
}