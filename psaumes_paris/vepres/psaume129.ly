\include "../../include/paramGen.ily"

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
    \key g \minor
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK d'\breve f4
    \bar "|"
    \exportOK f\breve d4 f4 g4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK g\breve bes4
    \bar "|"
    \exportOK bes\breve a1 g4
    \bar "|."
  }
}