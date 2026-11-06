\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 148"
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
    \exportOK g'\breve f1 es4
    \bar "|"
    \exportOK bes'\breve g1 f4
    \bar "|"
    \exportOK as\breve g4 f4
    \bar "|"
    \exportOK as\breve f1 g4
    \bar "|."
  }
}