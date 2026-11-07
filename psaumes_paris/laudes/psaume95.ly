\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 95"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup {1}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key a \major
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK a'\breve fis4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK a\breve b1 a4
    \bar "|"
    \exportOK a\breve fis1 e4
    \bar "|."
  }
}