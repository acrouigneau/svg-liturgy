\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 20"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key re \major
    \cadenzaOn
    \stemOff si'\breve \stemOn la8 sol fad4
    \bar "|"
    \stemOff la\breve \stemOn fad8 sol mi4
    \bar "||"
    \stemOff si'\breve ^\markup{+} \stemOn la4
    \bar "|."
  }
}