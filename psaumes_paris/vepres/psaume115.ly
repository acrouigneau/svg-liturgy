\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 115"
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
    \exportOK e\breve^\markup{2} f4
    \bar "|"
    \exportOK f\breve^\markup{(3)} g4
    \bar "|"
    \exportOK g\breve^\markup{(4)} a4
    \bar "|"
    \exportOK c\breve^\markup{5} bes4
    \bar "|"
    \exportOK a\breve^\markup{6} f4 g4
    \bar "|."
  }
}