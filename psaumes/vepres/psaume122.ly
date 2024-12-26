\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 122"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sib \major
    \cadenzaOn
    \stemOff sib'\breve do\breve \stemOn sib4
    \bar "|"
    \stemOff sib\breve la\breve \stemOn sol4
    \bar "||"
    \stemOff sib\breve ^\markup{+} \stemOn sol4
    \bar "|."
  }
}