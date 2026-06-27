\include "../../include/paramGen.ily"
\language "italiano"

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
    \key sib \major
    \cadenzaOn
    \exportOK fa'\breve^\markup { 1 } sib1 sol4
    \bar "|"
    \exportOK sol\breve^\markup { 2 } do1 la4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK re\breve^\markup { (3) } do1 sib4
    \bar "|"
    \exportOK re\breve^\markup { (4) } do1 do4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK sib\breve^\markup { 5 } do1 re4
    \bar "|"
    \exportOK sol,\breve^\markup { 6 } sib1 sib4
    \bar "|."
  }
}