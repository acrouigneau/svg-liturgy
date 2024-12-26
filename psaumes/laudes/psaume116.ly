\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 116"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn fad8 mi re4
    \bar "|"
    \stemOff la'\breve \stemOn sol8 mi sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn mi4
    \bar "|."
  }
}