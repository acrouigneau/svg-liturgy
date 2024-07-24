\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 62"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key la \major
    \cadenzaOn
    \stemOff fad'1 sold \stemOn la4
    \bar "|"
    \stemOff la1 \stemOn sold4
    \bar "|"
    \stemOff si1 la \stemOn sold4
    \bar "|"
    \stemOff sold1 la \stemOn fad4
    \bar "|."
  }
}