\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 117"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup {}
\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key bes \major
    \cadenzaOn
    \exportOK f'\breve^\markup { 1 } bes1 g4
    \bar "|"
    \exportOK g\breve^\markup { 2 } c1 a4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK d\breve^\markup { (3) } c1 bes4
    \bar "|"
    \exportOK d\breve^\markup { (4) } c1 c4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK bes\breve^\markup { 5 } c1 d4
    \bar "|"
    \exportOK g,\breve^\markup { 6 } bes1 bes4
    \bar "|."
  }
}