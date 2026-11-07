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
  g\breve s4 c a\breve:m d4 g g\breve s4
}

Soprane = \relative c' {
  \cadenzaOn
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
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}