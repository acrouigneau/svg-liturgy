\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 26"
  tagline = ##f
  %copyright = "I10"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn la8 sib sol4
    \bar "|"
    \stemOff fa\breve \stemOn re8 fa sol4
    \bar "||"
    \stemOff sol\breve \stemOn fa4
    \bar "|."
  }
}
