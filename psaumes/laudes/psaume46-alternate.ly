\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 46 alternatif"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup \text {(4), (5)}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \repeat volta 2{
    \stemOff sib'\breve do \stemOn sib4
    \bar "|"
    \stemOff mib,\breve sib' \stemOn lab8 sol4
    }
    \stemOff do,\breve re\breve \stemOn mib4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \stemOff mib\breve fa \stemOn sol4
    \bar "|"
    \stemOff lab\breve \stemOn sol8 fa4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \stemOff sib\breve lab \stemOn sol4
    \bar "|."
  }
}