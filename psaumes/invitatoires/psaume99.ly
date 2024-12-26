\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 99 (invitatoire)"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    \stemOff re'\breve mi \stemOn sol4
    \bar "|"
    \stemOff sol\breve si \stemOn la4
    \bar "|"
    \stemOff sol\breve mi \stemOn sol4
    \bar "|."
  }
}