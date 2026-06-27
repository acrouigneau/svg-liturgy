\include "../../include/paramGen.ily"
\language "italiano"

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
    \key fa \major
    \cadenzaOn
    \exportOK re'\breve^\markup{1} mi4
    \bar "|"
    \exportOK mi\breve^\markup{2} fa4
    \bar "|"
    \exportOK fa\breve^\markup{(3)} sol4
    \bar "|"
    \exportOK sol\breve^\markup{(4)} la4
    \bar "|"
    \exportOK do\breve^\markup{5} sib4
    \bar "|"
    \exportOK la\breve^\markup{6} fa4 sol4
    \bar "|."
  }
}