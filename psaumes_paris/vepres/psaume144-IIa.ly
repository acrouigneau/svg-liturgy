\include "../../include/paramGen.ily"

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
    \key g \major
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK a'\breve^\markup{(1)} g4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK a\breve^\markup{2} b1 g4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK g\breve^\markup{(3)} e1 g4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK g\breve^\markup{4} fis4 a4
    \bar "|."
  }
}