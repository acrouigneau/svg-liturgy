\version "2.24.3"
\include "../paramGen.ily"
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

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "Berthier" }
    }
    \relative
    {
      \global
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
      Tou -- tes les œu -- vres du Sei -- gneur, bé -- nis -- sez le Sei -- gneur...
    }
  >>
}