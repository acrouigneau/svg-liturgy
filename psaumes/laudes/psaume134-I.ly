\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 134 (lundi IV, laudes)"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff sol'\breve si \stemOn la4
    \bar "|"
    \stemOff sol\breve mi \stemOn re8 mi sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn mi4
    \bar "|."
  }
}