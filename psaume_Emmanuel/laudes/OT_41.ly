\version "2.24.3"
\include "../../include/paramGen.ily"



\header {
  %title = "Cantique de l'Ancien Testament 41"
  tagline = ##f
  %copyright = "Berthier"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      c1 f2 g c
    }
    \new Staff \with {
      \override InstrumentName.X-offset = #0.5 \override InstrumentName.Y-offset = #2.8 instrumentName = \markup { \box "Berthier" }
    }
    \relative
    {
      \global
      \key a \minor
      \time 2/4
      % une ligne par phrase du texte : le MIDI de la psalmodie fait un silence entre deux lignes
      \exportOK c''4 c8 c \bar "|" c8 c c b a4
      \exportOK g8 a \bar "|" b4 a8 b c2
      \bar "|."
    }
    \addlyrics{
      \GlobalLyrics
      Tou -- tes les œu -- vres du Sei -- gneur, \bold bé -- nis -- sez le Sei -- gneur...
    }
  >>
}