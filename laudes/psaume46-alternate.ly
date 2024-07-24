\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 46 alternatif"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup \text {(4), (5)}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \repeat volta 2{
    \stemOff sib'1 do \stemOn sib4
    \bar "|"
    \stemOff mib,1 sib' \stemOn lab8 sol4
    }
    \stemOff do,1 re1 \stemOn mib4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \stemOff mib1 fa \stemOn sol4
    \bar "|"
    \stemOff lab1 \stemOn sol8 fa4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \stemOff sib1 lab \stemOn sol4
    \bar "|."
  }
}