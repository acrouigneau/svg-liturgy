\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 113 A"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    mi'\breve la4 \bar "|"
    la\breve \stemUp si8 sol la4 \bar "||"
    mi\breve ^\markup{ +  } re4 \bar "|."
  }
}