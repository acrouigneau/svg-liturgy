\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 134 I (vendredi III, vêpres)"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    sol'\breve si la4
    \bar "|"
    sol\breve mi re8 mi sol4
    \bar "||"
    sol\breve ^\markup{ + } mi4
    \bar "|."
  }
}