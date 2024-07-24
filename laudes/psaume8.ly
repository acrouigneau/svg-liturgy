\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 8"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff re'1 fad \stemOn la4
    \bar "|"
    \stemOff la1 si \stemOn la4
    \bar "|"
    \stemOff la4 fad1 sold \stemOn fad4
    \bar "|"
    \stemOff fad4 mi1 fad \stemOn re4
    \bar "|."
  }
}