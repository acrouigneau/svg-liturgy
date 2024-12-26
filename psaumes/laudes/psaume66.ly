\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 66"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff re'\breve sol \stemOn si4
    \bar "|"
    \stemOff si\breve la \stemOn sol4
    \bar "|"
    \stemOff sol\breve fad \stemOn mi4
    \bar "|"
    \stemOff mi\breve sol \stemOn la4
    \bar "|."
  }
}