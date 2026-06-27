\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 46 alternatif"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup "(4), (5)"

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key mib \major
    \cadenzaOn
    \repeat volta 2{
    \exportOK sib'\breve do1 sib4
    \bar "|"
    \exportOK mib,\breve sib'1 lab4 sol4
    }
    \exportOK do,\breve re1 mib4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK mib\breve fa1 sol4
    \bar "|"
    \exportOK lab\breve sol4 fa4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK sib\breve lab1 sol4
    \bar "|."
  }
}