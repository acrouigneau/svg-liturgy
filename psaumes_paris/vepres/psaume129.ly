\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 129"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup "v. 5"

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \minor
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK re'\breve fa4
    \bar "|"
    \exportOK fa\breve re4 fa4 sol4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK sol\breve sib4
    \bar "|"
    \exportOK sib\breve la1 sol4
    \bar "|."
  }
}