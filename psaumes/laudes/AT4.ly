\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 4"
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
    \stemOff la\breve dod \stemOn si4
    \bar "|"
    \stemOff la\breve fad \stemOn la8 fad4
    \bar "|."
  }
}