\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 41"
  tagline = ##f
  %copyright = "Berthier"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key la \minor
    do''4 do8 do
    \bar "|"
    do8 do do si
    la4 sol8 la
    \bar "|"
    si4 la8 si
    do4
    \bar "|."
  }
  \addlyrics{
      \override LyricText.self-alignment-X = #CENTER
      Tou -- tes les oeu -- vres du Sei -- gneur, bé -- nis -- sez le Sei -- gneur...
    }
}