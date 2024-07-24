\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 4"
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
    \stemOff la1 dod \stemOn si4
    \bar "|"
    \stemOff la1 fad \stemOn la8 fad4
    \bar "|."
  }
}