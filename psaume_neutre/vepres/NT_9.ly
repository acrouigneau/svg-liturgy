\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 9"
  tagline = ##f
  %copyright = "CLH 183"
}

timeLine = {
  \global
  \key g \major
  \partial 4*2
}

accords = \chordmode {
  \GlobalChords
  e\breve:m \parenthesize b8:m c4
  a\breve:m e4:m b
  c\breve a4:m e:m
  a\breve:m e4:m b
}

Soprane = \relative c' {
  \cadenzaOn
  \exportOK e\breve fis8 g4
  \bar "|"
  \exportOK a\breve b8[ c8] b4
  \bar "|"
  \exportOK c\breve d8[ c8] b4
  \bar "|"
  \exportOK a\breve b8[ c8] b4
  \bar "|."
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