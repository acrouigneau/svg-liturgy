\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 95"
  tagline = ##f
  %copyright = "I10"
}

voltaOption = \markup {1}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \minor
    \cadenzaOn
    \stemOff sol'\breve \stemOn la8 sib sol4
    \bar "|"
    \stemOff fa\breve \stemOn re8 fa sol4
    \bar "|"
    \stemOff sol\breve ^\markup{+} \stemOn fa4
    \bar "|."
  }
}