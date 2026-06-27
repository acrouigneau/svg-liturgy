\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Psaume 138 II"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption =     \markup "(3)"

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key do \major
    \cadenzaOn
    \exportOK mi'\breve la1 sol4 la4
    \bar "|"
    \exportOK si\breve do1 si4 la4
    \bar "|"
        \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK la\breve sol4 fa4
        \set Score.repeatCommands = #'((volta #f))

    \bar "|"
    \exportOK la\breve sol4 mi4
    \bar "|."
  }
}