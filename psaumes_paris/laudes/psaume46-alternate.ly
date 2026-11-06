\include "../../include/paramGen.ily"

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
    \key es \major
    \cadenzaOn
    \repeat volta 2{
    \exportOK bes'\breve c1 bes4
    \bar "|"
    \exportOK es,\breve bes'1 as4 g4
    }
    \exportOK c,\breve d1 es4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \exportOK es\breve f1 g4
    \bar "|"
    \exportOK as\breve g4 f4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \exportOK bes\breve as1 g4
    \bar "|."
  }
}