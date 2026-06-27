\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 144 II"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup ""

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK la'\breve^\markup{(1)} sol4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK la\breve^\markup{2} si1 sol4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK sol\breve^\markup{(3)} mi1 sol4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK sol\breve^\markup{4} fad4 la4
    \bar "|."
  }
}