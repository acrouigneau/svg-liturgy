\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 66 (invitatoire)"
  %tagline = ##f
  copyright = "P4 (Mériadec du B.)"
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
    \stemOff sol\breve fad\breve \stemOn mi4
    \bar "|"
    \stemOff mi\breve sol \stemOn la4
    \bar "|."
  }
}