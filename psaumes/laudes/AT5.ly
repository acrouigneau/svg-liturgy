\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 5"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key do \major
    \cadenzaOn
    \stemOff la'\breve do \stemOn si4
    \bar "|"
    \stemOff la\breve sol \stemOn mi4
    \bar "||"
    \stemOff la\breve ^\markup{ + } \stemOn sol4
    \bar "|."
  }
}