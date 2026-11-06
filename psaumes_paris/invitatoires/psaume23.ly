\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 23 (invitatoire)"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    \exportOK d'\breve^\markup{1} e4
    \bar "|"
    \exportOK e\breve^\markup{2} f1 g4 a4
    \bar "|"
    \exportOK a\breve^\markup{(3)} g4
    \bar "|"
    \exportOK g\breve^\markup{4} e1 d4 c4 d4
    \bar "|."
  }
}