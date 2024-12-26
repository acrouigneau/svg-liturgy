\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 62"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key la \major
    \cadenzaOn
    \stemOff fad'\breve sold \stemOn la4
    \bar "|"
    \stemOff la\breve \stemOn sold4
    \bar "|"
    \stemOff si\breve la \stemOn sold4
    \bar "|"
    \stemOff sold\breve la \stemOn fad4
    \bar "|."
  }
}