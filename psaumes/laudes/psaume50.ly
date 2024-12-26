\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 50"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn mi4
    \bar "|"
    \stemOff sol\breve \stemOn mi8 sol la4
    \bar "|"
    \stemOff si\breve sol \stemOn la4
    \bar "|"
    \stemOff la\breve sol \stemOn mi4
    \bar "|."
  }
}