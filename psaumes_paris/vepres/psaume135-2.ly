\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 135-2"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup "(2)"

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key la \major
    \cadenzaOn
    \exportOK la'\breve^\markup{1} sold4 fad4
    \bar "|"
    \exportOK si\breve^\markup{TOUS} la1 sold4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK la\breve fad4 la si4
    \bar "|"
    \exportOK dod\breve^\markup{TOUS} la1 si4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK sold\breve^\markup{3} la1 fad4 mi re4
    \bar "|"
    \exportOK re\breve^\markup{TOUS} fad1 mi4
    \bar "|."
  }
}