\include "../../include/paramGen.ily"
\language "italiano"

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
    \key la \major
    \cadenzaOn
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK la'\breve fad4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK la\breve si1 la4
    \bar "|"
    \exportOK la\breve fad1 mi4
    \bar "|."
  }
}