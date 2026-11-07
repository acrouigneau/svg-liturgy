\include "../../include/paramGen.ily"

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
    \key c \major
    \cadenzaOn
    \exportOK e'\breve a1 g4 a4
    \bar "|"
    \exportOK b\breve c1 b4 a4
    \bar "|"
        \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK a\breve g4 f4
        \set Score.repeatCommands = #'((volta #f))

    \bar "|"
    \exportOK a\breve g4 e4
    \bar "|."
  }
}