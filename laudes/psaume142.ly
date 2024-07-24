\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 142"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff si'1 do1 \stemOn si8 la si4
    \bar "|"
    \stemOff si1 la \stemOn si8 mi,4
    \bar "||"
    \stemOff si'1^\markup{ + } \stemOn la4
    \bar "|."
  }
}