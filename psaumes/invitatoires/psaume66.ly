\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 66 (invitatoire)"
  tagline = ##f
  %copyright = "P4 (Mériadec du B.)"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key sol \major
    \cadenzaOn
    re'\breve sol  si4
    \bar "|"
    si\breve la  sol4
    \bar "|"
    sol\breve fad\breve  mi4
    \bar "|"
    mi\breve sol  la4
    \bar "|."
  }
}