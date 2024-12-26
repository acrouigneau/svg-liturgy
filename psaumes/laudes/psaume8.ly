\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 8"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff re'\breve fad \stemOn la4
    \bar "|"
    \stemOff la\breve si \stemOn la4
    \bar "|"
    \stemOff la4 fad\breve sold \stemOn fad4
    \bar "|"
    \stemOff fad4 mi\breve fad \stemOn re4
    \bar "|."
  }
}