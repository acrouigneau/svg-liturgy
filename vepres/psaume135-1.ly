\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 135-1"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaOption =     \markup {\text {"(2)"}}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key la \major
    \cadenzaOn
    \stemOff la'1 \stemOn sold4  fad4
    \bar "|"
    \stemOff si1^\markup{TOUS} la1 \stemOn sold4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \stemOff la1 \stemOn fad8 la si4
    \bar "|"
    \stemOff dod1^\markup{TOUS} la1 \stemOn si4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \stemOff sold1 la1 \stemOn fad8 mi re4
    \bar "|"
    \stemOff re1^\markup{TOUS} fad1 \stemOn mi4
    \bar "|."
  }
}