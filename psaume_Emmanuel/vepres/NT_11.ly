\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 11"
  %copyright = "CLH 194"
}

timeLine = {
  \global
  \key g \major
}

accords = \chordmode {
  \GlobalChords
  g4 d e2:m7 a4:m a d2 c4 g a2:m g1
  g\breve s4 c a\breve:m d4 g g\breve s4
}

Soprane = \relative {
  \time 4/4
  d'8 g a b b4 a8 g
  e4 g8 a a2
  c4 ( b) a g8 e
  g1 \bar "|." \break \cadenzaOn
  \exportOK d\breve b8[ d8] e4
  \bar "|"
  \exportOK e\breve g8[ fis8] g4
  \flexBar
  d\breve b4
  \bar "|."
}

refrainWords =
\lyricmode {
  \GlobalLyrics
  Gran -- des~et mer -- veil -- leu -- ses tes œu -- vres, Sei -- gneur,
  ô __ Roi des na -- tions.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Sop" \Soprane
      \new Lyrics \lyricsto "Sop" { \refrainWords }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}