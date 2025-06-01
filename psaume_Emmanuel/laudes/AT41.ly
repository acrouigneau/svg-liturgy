\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 41"
  tagline = ##f
  %copyright = "Berthier"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      la1:m fa2 sol do
    }
    \new Staff \with {
      \override InstrumentName.X-offset = #0.5 \override InstrumentName.Y-offset = #2.8 instrumentName = \markup { \box "Berthier" }
    }
    \relative
    {
      \global
      \key la \minor
      \time 2/4
      do''4 do8 do
      \bar "|"
      do8 do do si
      la4 sol8 la
      \bar "|"
      si4 la8 si
      do2
      \bar "|."
    }
    \addlyrics{
      \override LyricText.self-alignment-X = #CENTER
      Tou -- tes les œu -- vres du Sei -- gneur, bé -- nis -- sez le Sei -- gneur...
    }
  >>
}