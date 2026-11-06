\include "../../include/paramGen.ily"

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
    \key a \major
    \cadenzaOn
    \exportOK a'\breve^\markup{1} gis4 fis4
    \bar "|"
    \exportOK b\breve^\markup{TOUS} a1 gis4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK a\breve fis4 a b4
    \bar "|"
    \exportOK cis\breve^\markup{TOUS} a1 b4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK gis\breve^\markup{3} a1 fis4 e d4
    \bar "|"
    \exportOK d\breve^\markup{TOUS} fis1 e4
    \bar "|."
  }
}